// Compiles larp_hdr_screenshot_join alone (dxc -T ps_6_0 -E main), to read its DXIL: not a shader any pipeline uses.
#include "screenshot_join.hlsl"
float4 main(float3 frame : A) : SV_Target0
{
    return float4(larp_hdr_screenshot_join(frame), 1.0f);
}
