; dxc 1.10(5607-b6a4228f)(1.10.2611.19) | -T ps_6_0 -E main -HV 2021 -O3 -Gis
; src-fnv1a64: 0afd2530928feee3
; LarpHdrConfig                     cbuffer      NA          NA     CB0   cb13,space50     1
define void @main() {
  %1 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 2, i32 0, i32 13, i1 false)
  %2 = call float @dx.op.loadInput.f32(i32 4, i32 0, i32 0, i8 0, i32 undef), !dx.precise !17
  %3 = call float @dx.op.loadInput.f32(i32 4, i32 0, i32 0, i8 1, i32 undef), !dx.precise !17
  %4 = call float @dx.op.loadInput.f32(i32 4, i32 0, i32 0, i8 2, i32 undef), !dx.precise !17
  %5 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %1, i32 0)
  %6 = extractvalue %dx.types.CBufRet.f32 %5, 2
  %7 = call float @dx.op.binary.f32(i32 35, float %6, float 4.000000e+01), !dx.precise !17
  %8 = call float @dx.op.binary.f32(i32 36, float %7, float 1.000000e+03), !dx.precise !17
  %9 = fmul float %2, 0x3FFB47E380000000
  %10 = call float @dx.op.tertiary.f32(i32 46, float 0xBFE3E5B8A0000000, float %3, float %9), !dx.precise !17
  %11 = call float @dx.op.tertiary.f32(i32 46, float 0xBFB5507420000000, float %4, float %10), !dx.precise !17
  %12 = fmul float %2, 0xBFC0AC3E00000000
  %13 = call float @dx.op.tertiary.f32(i32 46, float 0x3FF240BC80000000, float %3, float %12), !dx.precise !17
  %14 = call float @dx.op.tertiary.f32(i32 46, float 0xBF859A5B60000000, float %4, float %13), !dx.precise !17
  %15 = fmul float %2, 0xBF98945600000000
  %16 = call float @dx.op.tertiary.f32(i32 46, float 0xBFC0820E20000000, float %3, float %15), !dx.precise !17
  %17 = call float @dx.op.tertiary.f32(i32 46, float 0x3FF2729320000000, float %4, float %16), !dx.precise !17
  %18 = fdiv float %11, %8
  %19 = fdiv float %14, %8
  %20 = fdiv float %17, %8
  %21 = call float @dx.op.unary.f32(i32 6, float %18), !dx.precise !17
  %22 = fcmp ugt float %21, 0.000000e+00
  br i1 %22, label %23, label %30
; <label>:23
  %24 = call float @dx.op.unary.f32(i32 23, float %21), !dx.precise !17
  %25 = fmul float %24, 0x3FDAAAAAA0000000
  %26 = call float @dx.op.unary.f32(i32 21, float %25), !dx.precise !17
  %27 = fcmp olt float %18, 0.000000e+00
  %28 = fsub float -0.000000e+00, %26
  %29 = select i1 %27, float %28, float %26
  br label %30
; <label>:30
  %31 = phi float [ %29, %23 ], [ 0.000000e+00, %0 ]
  %32 = call float @dx.op.unary.f32(i32 6, float %19), !dx.precise !17
  %33 = fcmp ugt float %32, 0.000000e+00
  br i1 %33, label %34, label %41
; <label>:34
  %35 = call float @dx.op.unary.f32(i32 23, float %32), !dx.precise !17
  %36 = fmul float %35, 0x3FDAAAAAA0000000
  %37 = call float @dx.op.unary.f32(i32 21, float %36), !dx.precise !17
  %38 = fcmp olt float %19, 0.000000e+00
  %39 = fsub float -0.000000e+00, %37
  %40 = select i1 %38, float %39, float %37
  br label %41
; <label>:41
  %42 = phi float [ %40, %34 ], [ 0.000000e+00, %30 ]
  %43 = call float @dx.op.unary.f32(i32 6, float %20), !dx.precise !17
  %44 = fcmp ugt float %43, 0.000000e+00
  br i1 %44, label %45, label %52
; <label>:45
  %46 = call float @dx.op.unary.f32(i32 23, float %43), !dx.precise !17
  %47 = fmul float %46, 0x3FDAAAAAA0000000
  %48 = call float @dx.op.unary.f32(i32 21, float %47), !dx.precise !17
  %49 = fcmp olt float %20, 0.000000e+00
  %50 = fsub float -0.000000e+00, %48
  %51 = select i1 %49, float %50, float %48
  br label %52
; <label>:52
  %53 = phi float [ %51, %45 ], [ 0.000000e+00, %41 ]
  call void @dx.op.storeOutput.f32(i32 5, i32 0, i32 0, i8 0, float %31)
  call void @dx.op.storeOutput.f32(i32 5, i32 0, i32 0, i8 1, float %42)
  call void @dx.op.storeOutput.f32(i32 5, i32 0, i32 0, i8 2, float %53)
  call void @dx.op.storeOutput.f32(i32 5, i32 0, i32 0, i8 3, float 1.000000e+00)
  ret void
}
