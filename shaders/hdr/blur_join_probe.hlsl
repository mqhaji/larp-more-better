// Compiles larp_hdr_blur_join alone (dxc -T ps_6_0 -E main), to read its DXIL: not a shader any pipeline uses.
#include "blur_join.hlsl"
float4 main(float3 ap1 : A, float gamma : B) : SV_Target0
{
    return float4(larp_hdr_blur_join(ap1, gamma), 1.0f);
}
