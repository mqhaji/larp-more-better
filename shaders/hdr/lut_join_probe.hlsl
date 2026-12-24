// Compiles larp_hdr_lut_join alone (dxc -T ps_6_0 -E main), to read its DXIL: not a shader any pipeline uses.
#include "lut_join.hlsl"
ByteAddressBuffer b_params : register(t0);
ByteAddressBuffer b_lut : register(t1);
float4 main(uint3 tid : A, uint gamut_compress : B) : SV_Target0
{
    return float4(larp_hdr_lut_join(tid, gamut_compress != 0u, b_params, b_lut), 1.0f);
}
