// Compiles BT.2020 -> BT.709 gamma 2.4 encode for planar ICtCp footage (dxc -T ps_6_0 -E main).
#include "sdr_effects.hlsli"
float4 main(float3 fg_bt2020 : A) : SV_Target0
{
    return float4(larp_sign_pow(mul(renodx::color::BT2020_TO_BT709_MAT, fg_bt2020), 1.f / 2.4f), 1.0f);
}
