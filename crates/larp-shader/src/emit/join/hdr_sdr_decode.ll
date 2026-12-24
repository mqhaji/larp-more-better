; dxc 1.10(5607-b6a4228f)(1.10.2611.19) | -T ps_6_0 -E main -HV 2021 -O3 -Gis
; src-fnv1a64: 3ea36a71c68984b3
; LarpHdrConfig                     cbuffer      NA          NA     CB0   cb13,space50     1
define void @main() {
  %1 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 2, i32 0, i32 13, i1 false)
  %2 = call float @dx.op.loadInput.f32(i32 4, i32 0, i32 0, i8 0, i32 undef), !dx.precise !17
  %3 = call float @dx.op.loadInput.f32(i32 4, i32 0, i32 0, i8 1, i32 undef), !dx.precise !17
  %4 = call float @dx.op.loadInput.f32(i32 4, i32 0, i32 0, i8 2, i32 undef), !dx.precise !17
  %5 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %1, i32 0)
  %6 = extractvalue %dx.types.CBufRet.f32 %5, 0
  %7 = call float @dx.op.unary.f32(i32 26, float %6), !dx.precise !17
  %8 = fptosi float %7 to i32
  %9 = extractvalue %dx.types.CBufRet.f32 %5, 2
  %10 = call float @dx.op.binary.f32(i32 35, float %9, float 4.000000e+01), !dx.precise !17
  %11 = call float @dx.op.binary.f32(i32 36, float %10, float 1.000000e+03), !dx.precise !17
  %12 = icmp eq i32 %8, 4
  br i1 %12, label %13, label %17
; <label>:13
  %14 = call float @dx.op.unary.f32(i32 7, float %2), !dx.precise !17
  %15 = call float @dx.op.unary.f32(i32 7, float %3), !dx.precise !17
  %16 = call float @dx.op.unary.f32(i32 7, float %4), !dx.precise !17
  br label %17
; <label>:17
  %18 = phi float [ %14, %13 ], [ %2, %0 ]
  %19 = phi float [ %15, %13 ], [ %3, %0 ]
  %20 = phi float [ %16, %13 ], [ %4, %0 ]
  %21 = call float @dx.op.unary.f32(i32 6, float %18), !dx.precise !17
  %22 = fcmp ugt float %21, 0.000000e+00
  br i1 %22, label %23, label %30
; <label>:23
  %24 = call float @dx.op.unary.f32(i32 23, float %21), !dx.precise !17
  %25 = fmul float %24, 0x4003333340000000
  %26 = call float @dx.op.unary.f32(i32 21, float %25), !dx.precise !17
  %27 = fcmp olt float %18, 0.000000e+00
  %28 = fsub float -0.000000e+00, %26
  %29 = select i1 %27, float %28, float %26
  br label %30
; <label>:30
  %31 = phi float [ %29, %23 ], [ 0.000000e+00, %17 ]
  %32 = call float @dx.op.unary.f32(i32 6, float %19), !dx.precise !17
  %33 = fcmp ugt float %32, 0.000000e+00
  br i1 %33, label %34, label %41
; <label>:34
  %35 = call float @dx.op.unary.f32(i32 23, float %32), !dx.precise !17
  %36 = fmul float %35, 0x4003333340000000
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
  %47 = fmul float %46, 0x4003333340000000
  %48 = call float @dx.op.unary.f32(i32 21, float %47), !dx.precise !17
  %49 = fcmp olt float %20, 0.000000e+00
  %50 = fsub float -0.000000e+00, %48
  %51 = select i1 %49, float %50, float %48
  br label %52
; <label>:52
  %53 = phi float [ %51, %45 ], [ 0.000000e+00, %41 ]
  %54 = fmul float %11, %31
  %55 = fmul float %11, %42
  %56 = fmul float %11, %53
  %57 = fmul float %54, 0x3FE39E7E60000000
  %58 = call float @dx.op.tertiary.f32(i32 46, float 0x3FD5BABF40000000, float %55, float %57), !dx.precise !17
  %59 = call float @dx.op.tertiary.f32(i32 46, float 0x3FA8421D80000000, float %56, float %58), !dx.precise !17
  %60 = fmul float %54, 0x3FB1F83740000000
  %61 = call float @dx.op.tertiary.f32(i32 46, float 0x3FED52C560000000, float %55, float %60), !dx.precise !17
  %62 = call float @dx.op.tertiary.f32(i32 46, float 0x3F8B8CF180000000, float %56, float %61), !dx.precise !17
  %63 = fmul float %54, 0x3F951C4100000000
  %64 = call float @dx.op.tertiary.f32(i32 46, float 0x3FBC0CC3E0000000, float %55, float %63), !dx.precise !17
  %65 = call float @dx.op.tertiary.f32(i32 46, float 0x3FEBD58560000000, float %56, float %64), !dx.precise !17
  call void @dx.op.storeOutput.f32(i32 5, i32 0, i32 0, i8 0, float %59)
  call void @dx.op.storeOutput.f32(i32 5, i32 0, i32 0, i8 1, float %62)
  call void @dx.op.storeOutput.f32(i32 5, i32 0, i32 0, i8 2, float %65)
  call void @dx.op.storeOutput.f32(i32 5, i32 0, i32 0, i8 3, float 1.000000e+00)
  ret void
}
