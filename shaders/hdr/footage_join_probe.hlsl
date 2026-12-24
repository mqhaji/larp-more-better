// Compiles larp_footage_join alone (dxc -T ps_6_0 -E main), to read its DXIL: not a shader any pipeline uses.
#include "footage_join.hlsl"
float4 main(
    float3 fg : A,
    float3 bg_ap1_nits : B,
    float blend_alpha : C,
    nointerpolation uint mode : D) : SV_Target0
{
    return float4(larp_footage_join(fg, bg_ap1_nits, blend_alpha, mode), 1.0f);
}
