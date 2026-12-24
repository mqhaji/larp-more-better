// Compiles larp_hdr_calibration_join alone (dxc -T ps_6_0 -E main), to read its DXIL: not a shader any pipeline uses.
#include "calibration_join.hlsl"
ByteAddressBuffer b_params : register(t0);
float4 main(float3 scene : A) : SV_Target0
{
    return float4(larp_hdr_calibration_join(scene, b_params), 1.0f);
}
