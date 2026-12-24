# Regenerates the runtime join bodies from the standalone pixel shader probes.
# Set DXC to the pinned compiler executable if it is not on PATH.
$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
$dxc = if ($env:DXC) { $env:DXC } else { (Get-Command dxc).Source }
$pinned = '1.10(5607-b6a4228f)(1.10.2611.19)'
$version = (& $dxc --version) -join ' '
if ($LASTEXITCODE -ne 0) {
    throw "DXC failed. Found $version"
}
if (-not $version.Contains($pinned)) {
    if ($version -match '1\.(9|10)\(') {
        Write-Warning "DXC $pinned is pinned; building with $version"
    } else {
        throw "DXC $pinned (or compatible 1.9/1.10) required. Found $version"
    }
}

function Build-JoinIr([string]$probe, [string]$outRelative) {
    $tmp = Join-Path ([IO.Path]::GetTempPath()) ("larp-hdr-join-" + [Guid]::NewGuid())
    New-Item -ItemType Directory $tmp | Out-Null
    Push-Location (Join-Path $root 'shaders/hdr')
    try {
        $ir = Join-Path $tmp 'probe.ll'
        & $dxc -T ps_6_0 -E main -HV 2021 -O3 -Gis -Fc $ir -Fo (Join-Path $tmp 'probe.dxil') $probe
        if ($LASTEXITCODE -ne 0) { throw "DXC exited with $LASTEXITCODE for $probe" }
        $source = Get-Content $ir
        $resources = $source | Where-Object { $_ -match '^; \S+\s+(cbuffer|sampler|texture|UAV)\s+\S+\s+\S+\s+(CB|S|T|U)\d+' }
        $inside = $false
        $body = foreach ($line in $source) {
            if ($line -match '^define void @main') { $inside = $true }
            if ($inside) {
                $line = ($line -replace '  ; [A-Za-z_0-9]+\(.*$', '' -replace ' *; preds = .*$', '').TrimEnd()
                if ($line) { $line }
            }
            if ($inside -and $line -eq '}') { break }
        }
        if (!$body) { throw "Missing function body for $probe" }
        if ($body -cmatch ' fast ') { throw "Unexpected fast-math flags in $probe" }
        if ($body -cmatch '\balloca\b') { throw "Unexpected alloca in $probe" }
        if ($body -cmatch '\bgetelementptr\b') { throw "Unexpected getelementptr in $probe" }
        $lines = @("; dxc $pinned | -T ps_6_0 -E main -HV 2021 -O3 -Gis") + $resources + $body
        $out = Join-Path $root $outRelative
        [IO.File]::WriteAllText($out, (($lines -join [char]10) + [char]10))
        Write-Host "$outRelative : $($lines.Count) lines"
    }
    finally {
        Pop-Location
        Remove-Item -Recurse -Force $tmp
    }
}

Build-JoinIr 'join_probe.hlsl' 'crates/larp-shader/src/emit/join/hdr_join.ll'
Build-JoinIr 'lut_join_probe.hlsl' 'crates/larp-shader/src/emit/join/hdr_lut_join.ll'
Build-JoinIr 'calibration_join_probe.hlsl' 'crates/larp-shader/src/emit/join/hdr_calibration_join.ll'
Build-JoinIr 'screenshot_join_probe.hlsl' 'crates/larp-shader/src/emit/join/hdr_screenshot_join.ll'
Build-JoinIr 'blur_join_probe.hlsl' 'crates/larp-shader/src/emit/join/hdr_blur_join.ll'
Build-JoinIr 'sdr_encode_probe.hlsl' 'crates/larp-shader/src/emit/join/hdr_sdr_encode.ll'
Build-JoinIr 'sdr_decode_probe.hlsl' 'crates/larp-shader/src/emit/join/hdr_sdr_decode.ll'
Build-JoinIr 'footage_join_probe.hlsl' 'crates/larp-shader/src/emit/join/hdr_footage_join.ll'
Build-JoinIr 'footage_ictcp_probe.hlsl' 'crates/larp-shader/src/emit/join/hdr_footage_ictcp.ll'
