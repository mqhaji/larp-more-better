// Compiles larp_encode_for_sdr_effects alone (dxc -T ps_6_0 -E main), to read its DXIL: not a shader any pipeline uses.
#include "sdr_effects.hlsli"
float4 main(float3 ap1 : A) : SV_Target0
{
    return float4(larp_encode_for_sdr_effects(ap1), 1.0f);
}
