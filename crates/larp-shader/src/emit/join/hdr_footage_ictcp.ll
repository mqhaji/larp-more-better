; dxc 1.10(5607-b6a4228f)(1.10.2611.19) | -T ps_6_0 -E main -HV 2021 -O3 -Gis
; src-fnv1a64: 3fc64736164f2a44
define void @main() {
  %1 = call float @dx.op.loadInput.f32(i32 4, i32 0, i32 0, i8 0, i32 undef), !dx.precise !14
  %2 = call float @dx.op.loadInput.f32(i32 4, i32 0, i32 0, i8 1, i32 undef), !dx.precise !14
  %3 = call float @dx.op.loadInput.f32(i32 4, i32 0, i32 0, i8 2, i32 undef), !dx.precise !14
  %4 = fmul float %1, 0x3FFA915F00000000
  %5 = call float @dx.op.tertiary.f32(i32 46, float 0xBFE2CDF4C0000000, float %2, float %4), !dx.precise !14
  %6 = call float @dx.op.tertiary.f32(i32 46, float 0xBFB2A64B00000000, float %3, float %5), !dx.precise !14
  %7 = fmul float %1, 0xBFBFE28B00000000
  %8 = call float @dx.op.tertiary.f32(i32 46, float 0x3FF2205BA0000000, float %2, float %7), !dx.precise !14
  %9 = call float @dx.op.tertiary.f32(i32 46, float 0xBF81198080000000, float %3, float %8), !dx.precise !14
  %10 = fmul float %1, 0xBF92961CC0000000
  %11 = call float @dx.op.tertiary.f32(i32 46, float 0xBFB9BF89C0000000, float %2, float %10), !dx.precise !14
  %12 = call float @dx.op.tertiary.f32(i32 46, float 0x3FF1E65140000000, float %3, float %11), !dx.precise !14
  %13 = call float @dx.op.unary.f32(i32 6, float %6), !dx.precise !14
  %14 = fcmp ugt float %13, 0.000000e+00
  br i1 %14, label %15, label %22
; <label>:15
  %16 = call float @dx.op.unary.f32(i32 23, float %13), !dx.precise !14
  %17 = fmul float %16, 0x3FDAAAAAA0000000
  %18 = call float @dx.op.unary.f32(i32 21, float %17), !dx.precise !14
  %19 = fcmp olt float %6, 0.000000e+00
  %20 = fsub float -0.000000e+00, %18
  %21 = select i1 %19, float %20, float %18
  br label %22
; <label>:22
  %23 = phi float [ %21, %15 ], [ 0.000000e+00, %0 ]
  %24 = call float @dx.op.unary.f32(i32 6, float %9), !dx.precise !14
  %25 = fcmp ugt float %24, 0.000000e+00
  br i1 %25, label %26, label %33
; <label>:26
  %27 = call float @dx.op.unary.f32(i32 23, float %24), !dx.precise !14
  %28 = fmul float %27, 0x3FDAAAAAA0000000
  %29 = call float @dx.op.unary.f32(i32 21, float %28), !dx.precise !14
  %30 = fcmp olt float %9, 0.000000e+00
  %31 = fsub float -0.000000e+00, %29
  %32 = select i1 %30, float %31, float %29
  br label %33
; <label>:33
  %34 = phi float [ %32, %26 ], [ 0.000000e+00, %22 ]
  %35 = call float @dx.op.unary.f32(i32 6, float %12), !dx.precise !14
  %36 = fcmp ugt float %35, 0.000000e+00
  br i1 %36, label %37, label %44
; <label>:37
  %38 = call float @dx.op.unary.f32(i32 23, float %35), !dx.precise !14
  %39 = fmul float %38, 0x3FDAAAAAA0000000
  %40 = call float @dx.op.unary.f32(i32 21, float %39), !dx.precise !14
  %41 = fcmp olt float %12, 0.000000e+00
  %42 = fsub float -0.000000e+00, %40
  %43 = select i1 %41, float %42, float %40
  br label %44
; <label>:44
  %45 = phi float [ %43, %37 ], [ 0.000000e+00, %33 ]
  call void @dx.op.storeOutput.f32(i32 5, i32 0, i32 0, i8 0, float %23)
  call void @dx.op.storeOutput.f32(i32 5, i32 0, i32 0, i8 1, float %34)
  call void @dx.op.storeOutput.f32(i32 5, i32 0, i32 0, i8 2, float %45)
  call void @dx.op.storeOutput.f32(i32 5, i32 0, i32 0, i8 3, float 1.000000e+00)
  ret void
}
