; dxc 1.10(5607-b6a4228f)(1.10.2611.19) | -T ps_6_0 -E main -HV 2021 -O3 -Gis
; src-fnv1a64: 3fc64736164f2a44
; LarpHdrConfig                     cbuffer      NA          NA     CB0   cb13,space50     1
; b_params                          texture    byte         r/o      T0             t0     1
; b_lut                             texture    byte         r/o      T1             t1     1
define void @main() {
  %1 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 0, i32 1, i32 1, i1 false)
  %2 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 0, i32 0, i32 0, i1 false)
  %3 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 2, i32 0, i32 13, i1 false)
  %4 = call i32 @dx.op.loadInput.i32(i32 4, i32 1, i32 0, i8 0, i32 undef)
  %5 = call i32 @dx.op.loadInput.i32(i32 4, i32 0, i32 0, i8 0, i32 undef)
  %6 = call i32 @dx.op.loadInput.i32(i32 4, i32 0, i32 0, i8 1, i32 undef)
  %7 = call i32 @dx.op.loadInput.i32(i32 4, i32 0, i32 0, i8 2, i32 undef)
  %8 = icmp ne i32 %4, 0
  %9 = call %dx.types.ResRet.i32 @dx.op.bufferLoad.i32(i32 68, %dx.types.Handle %1, i32 0, i32 undef)
  %10 = extractvalue %dx.types.ResRet.i32 %9, 0
  %11 = bitcast i32 %10 to float
  %12 = uitofp i32 %5 to float
  %13 = uitofp i32 %6 to float
  %14 = uitofp i32 %7 to float
  %15 = fmul float %12, %11
  %16 = fmul float %13, %11
  %17 = fmul float %14, %11
  %18 = fadd float %15, 0xBFDAC6B1A0000000
  %19 = fadd float %16, 0xBFDAC6B1A0000000
  %20 = fadd float %17, 0xBFDAC6B1A0000000
  %21 = fmul float %18, 1.400000e+01
  %22 = fmul float %19, 1.400000e+01
  %23 = fmul float %20, 1.400000e+01
  %24 = call float @dx.op.unary.f32(i32 21, float %21), !dx.precise !23
  %25 = call float @dx.op.unary.f32(i32 21, float %22), !dx.precise !23
  %26 = call float @dx.op.unary.f32(i32 21, float %23), !dx.precise !23
  %27 = call float @dx.op.tertiary.f32(i32 46, float 0x3FC70A3D80000000, float %24, float 0xBF696F8E80000000), !dx.precise !23
  %28 = call float @dx.op.tertiary.f32(i32 46, float 0x3FC70A3D80000000, float %25, float 0xBF696F8E80000000), !dx.precise !23
  %29 = call float @dx.op.tertiary.f32(i32 46, float 0x3FC70A3D80000000, float %26, float 0xBF696F8E80000000), !dx.precise !23
  %30 = call float @dx.op.binary.f32(i32 35, float 0x3D71979980000000, float %27), !dx.precise !23
  %31 = call float @dx.op.binary.f32(i32 35, float 0x3D71979980000000, float %28), !dx.precise !23
  %32 = call float @dx.op.binary.f32(i32 35, float 0x3D71979980000000, float %29), !dx.precise !23
  %33 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %3, i32 0)
  %34 = extractvalue %dx.types.CBufRet.f32 %33, 0
  %35 = call float @dx.op.unary.f32(i32 26, float %34), !dx.precise !23
  %36 = fptosi float %35 to i32
  %37 = fmul float %30, 0x3FDA649C60000000
  %38 = call float @dx.op.tertiary.f32(i32 46, float 0x3FD6E2A960000000, float %31, float %37), !dx.precise !23
  %39 = call float @dx.op.tertiary.f32(i32 46, float 0x3FC719FEA0000000, float %32, float %38), !dx.precise !23
  %40 = fmul float %30, 0x3FCB37C140000000
  %41 = call float @dx.op.tertiary.f32(i32 46, float 0x3FE6E2A960000000, float %31, float %40), !dx.precise !23
  %42 = call float @dx.op.tertiary.f32(i32 46, float 0x3FB27B3220000000, float %32, float %41), !dx.precise !23
  %43 = fmul float %30, 0x3F93CB7540000000
  %44 = call float @dx.op.tertiary.f32(i32 46, float 0x3FBE838CA0000000, float %31, float %43), !dx.precise !23
  %45 = call float @dx.op.tertiary.f32(i32 46, float 0x3FEE6AC260000000, float %32, float %44), !dx.precise !23
  %46 = fmul float %39, 0x3FF0355F00000000
  %47 = call float @dx.op.tertiary.f32(i32 46, float 0x3F7901E1A0000000, float %42, float %46), !dx.precise !23
  %48 = call float @dx.op.tertiary.f32(i32 46, float 0xBF8EA91DA0000000, float %45, float %47), !dx.precise !23
  %49 = fmul float %39, 0x3F7F882DE0000000
  %50 = call float @dx.op.tertiary.f32(i32 46, float 0x3FEFF0F7C0000000, float %42, float %49), !dx.precise !23
  %51 = call float @dx.op.tertiary.f32(i32 46, float 0xBF749C7740000000, float %45, float %50), !dx.precise !23
  %52 = fmul float %39, 0xBF6746A8C0000000
  %53 = call float @dx.op.tertiary.f32(i32 46, float 0x3F7330BF00000000, float %42, float %52), !dx.precise !23
  %54 = call float @dx.op.tertiary.f32(i32 46, float 0x3FED958FC0000000, float %45, float %53), !dx.precise !23
  %55 = fmul float %48, 0x3FF0CC06A0000000
  %56 = call float @dx.op.tertiary.f32(i32 46, float 0.000000e+00, float %51, float %55), !dx.precise !23
  %57 = call float @dx.op.tertiary.f32(i32 46, float 0xBF198E1300000000, float %54, float %56), !dx.precise !23
  %58 = fmul float %48, 0xBFDFBCE000000000
  %59 = call float @dx.op.tertiary.f32(i32 46, float 0x3FF5F91720000000, float %51, float %58), !dx.precise !23
  %60 = call float @dx.op.tertiary.f32(i32 46, float 0x3FB9264240000000, float %54, float %59), !dx.precise !23
  %61 = fmul float %48, 0.000000e+00
  %62 = call float @dx.op.tertiary.f32(i32 46, float 0.000000e+00, float %51, float %61), !dx.precise !23
  %63 = call float @dx.op.tertiary.f32(i32 46, float 0x3FEFB85620000000, float %54, float %62), !dx.precise !23
  %64 = and i32 %36, -2
  %65 = icmp ne i32 %64, 2
  %66 = and i1 %8, %65
  br i1 %66, label %67, label %204
; <label>:67
  %68 = call %dx.types.ResRet.i32 @dx.op.bufferLoad.i32(i32 68, %dx.types.Handle %1, i32 16, i32 undef)
  %69 = extractvalue %dx.types.ResRet.i32 %68, 0
  %70 = extractvalue %dx.types.ResRet.i32 %68, 1
  %71 = extractvalue %dx.types.ResRet.i32 %68, 2
  %72 = bitcast i32 %69 to float
  %73 = bitcast i32 %70 to float
  %74 = bitcast i32 %71 to float
  %75 = call %dx.types.ResRet.i32 @dx.op.bufferLoad.i32(i32 68, %dx.types.Handle %1, i32 28, i32 undef)
  %76 = extractvalue %dx.types.ResRet.i32 %75, 0
  %77 = extractvalue %dx.types.ResRet.i32 %75, 1
  %78 = extractvalue %dx.types.ResRet.i32 %75, 2
  %79 = bitcast i32 %76 to float
  %80 = bitcast i32 %77 to float
  %81 = bitcast i32 %78 to float
  %82 = call %dx.types.ResRet.i32 @dx.op.bufferLoad.i32(i32 68, %dx.types.Handle %1, i32 40, i32 undef)
  %83 = extractvalue %dx.types.ResRet.i32 %82, 0
  %84 = bitcast i32 %83 to float
  %85 = fmul float %57, 0x3FF7391880000000
  %86 = call float @dx.op.tertiary.f32(i32 46, float 0xBFCE45FC00000000, float %60, float %85), !dx.precise !23
  %87 = call float @dx.op.tertiary.f32(i32 46, float 0xBFCB82C780000000, float %63, float %86), !dx.precise !23
  %88 = fmul float %57, 0xBFB3990600000000
  %89 = call float @dx.op.tertiary.f32(i32 46, float 0x3FF2D1D640000000, float %60, float %88), !dx.precise !23
  %90 = call float @dx.op.tertiary.f32(i32 46, float 0xBFB9845C60000000, float %63, float %89), !dx.precise !23
  %91 = fmul float %57, 0x3F81080E80000000
  %92 = call float @dx.op.tertiary.f32(i32 46, float 0xBF78B57B80000000, float %60, float %91), !dx.precise !23
  %93 = call float @dx.op.tertiary.f32(i32 46, float 0x3FEFED4AC0000000, float %63, float %92), !dx.precise !23
  %94 = call float @dx.op.binary.f32(i32 35, float %87, float %90), !dx.precise !23
  %95 = call float @dx.op.binary.f32(i32 35, float %94, float %93), !dx.precise !23
  %96 = fcmp une float %95, 0.000000e+00
  %97 = call float @dx.op.unary.f32(i32 6, float %95), !dx.precise !23
  br i1 %96, label %98, label %105
; <label>:98
  %99 = fsub float %95, %87
  %100 = fsub float %95, %90
  %101 = fsub float %95, %93
  %102 = fdiv float %99, %97
  %103 = fdiv float %100, %97
  %104 = fdiv float %101, %97
  br label %105
; <label>:105
  %106 = phi float [ %102, %98 ], [ 0.000000e+00, %67 ]
  %107 = phi float [ %103, %98 ], [ 0.000000e+00, %67 ]
  %108 = phi float [ %104, %98 ], [ 0.000000e+00, %67 ]
  %109 = fsub float %72, %79
  %110 = fsub float %73, %80
  %111 = fsub float %74, %81
  %112 = fdiv float 1.000000e+00, %84
  %113 = fsub float -0.000000e+00, %84
  %114 = fsub float 1.000000e+00, %79
  %115 = fsub float 1.000000e+00, %80
  %116 = fsub float 1.000000e+00, %81
  %117 = fdiv float %114, %109
  %118 = fdiv float %115, %110
  %119 = fdiv float %116, %111
  %120 = call float @dx.op.unary.f32(i32 23, float %117), !dx.precise !23
  %121 = call float @dx.op.unary.f32(i32 23, float %118), !dx.precise !23
  %122 = call float @dx.op.unary.f32(i32 23, float %119), !dx.precise !23
  %123 = fmul float %120, %113
  %124 = fmul float %121, %113
  %125 = fmul float %122, %113
  %126 = call float @dx.op.unary.f32(i32 21, float %123), !dx.precise !23
  %127 = call float @dx.op.unary.f32(i32 21, float %124), !dx.precise !23
  %128 = call float @dx.op.unary.f32(i32 21, float %125), !dx.precise !23
  %129 = fadd float %126, -1.000000e+00
  %130 = fadd float %127, -1.000000e+00
  %131 = fadd float %128, -1.000000e+00
  %132 = call float @dx.op.unary.f32(i32 23, float %129), !dx.precise !23
  %133 = call float @dx.op.unary.f32(i32 23, float %130), !dx.precise !23
  %134 = call float @dx.op.unary.f32(i32 23, float %131), !dx.precise !23
  %135 = fmul float %112, %132
  %136 = fmul float %112, %133
  %137 = fmul float %112, %134
  %138 = call float @dx.op.unary.f32(i32 21, float %135), !dx.precise !23
  %139 = call float @dx.op.unary.f32(i32 21, float %136), !dx.precise !23
  %140 = call float @dx.op.unary.f32(i32 21, float %137), !dx.precise !23
  %141 = fdiv float %109, %138
  %142 = fdiv float %110, %139
  %143 = fdiv float %111, %140
  %144 = fsub float %106, %79
  %145 = fsub float %107, %80
  %146 = fsub float %108, %81
  %147 = fdiv float %144, %141
  %148 = fdiv float %145, %142
  %149 = fdiv float %146, %143
  %150 = fmul float %141, %147
  %151 = fmul float %142, %148
  %152 = fmul float %143, %149
  %153 = call float @dx.op.binary.f32(i32 35, float %147, float 0.000000e+00), !dx.precise !23
  %154 = call float @dx.op.binary.f32(i32 35, float %148, float 0.000000e+00), !dx.precise !23
  %155 = call float @dx.op.binary.f32(i32 35, float %149, float 0.000000e+00), !dx.precise !23
  %156 = call float @dx.op.unary.f32(i32 23, float %153), !dx.precise !23
  %157 = call float @dx.op.unary.f32(i32 23, float %154), !dx.precise !23
  %158 = call float @dx.op.unary.f32(i32 23, float %155), !dx.precise !23
  %159 = fmul float %84, %156
  %160 = fmul float %84, %157
  %161 = fmul float %84, %158
  %162 = call float @dx.op.unary.f32(i32 21, float %159), !dx.precise !23
  %163 = call float @dx.op.unary.f32(i32 21, float %160), !dx.precise !23
  %164 = call float @dx.op.unary.f32(i32 21, float %161), !dx.precise !23
  %165 = fadd float %162, 1.000000e+00
  %166 = fadd float %163, 1.000000e+00
  %167 = fadd float %164, 1.000000e+00
  %168 = call float @dx.op.unary.f32(i32 23, float %165), !dx.precise !23
  %169 = call float @dx.op.unary.f32(i32 23, float %166), !dx.precise !23
  %170 = call float @dx.op.unary.f32(i32 23, float %167), !dx.precise !23
  %171 = fmul float %112, %168
  %172 = fmul float %112, %169
  %173 = fmul float %112, %170
  %174 = call float @dx.op.unary.f32(i32 21, float %171), !dx.precise !23
  %175 = call float @dx.op.unary.f32(i32 21, float %172), !dx.precise !23
  %176 = call float @dx.op.unary.f32(i32 21, float %173), !dx.precise !23
  %177 = fdiv float %150, %174
  %178 = fdiv float %151, %175
  %179 = fdiv float %152, %176
  %180 = fadd float %79, %177
  %181 = fadd float %80, %178
  %182 = fadd float %81, %179
  %183 = fcmp olt float %106, %79
  %184 = fcmp olt float %107, %80
  %185 = fcmp olt float %108, %81
  %186 = select i1 %183, float %106, float %180
  %187 = select i1 %184, float %107, float %181
  %188 = select i1 %185, float %108, float %182
  %189 = fmul float %97, %186
  %190 = fmul float %97, %187
  %191 = fmul float %97, %188
  %192 = fsub float %95, %189
  %193 = fsub float %95, %190
  %194 = fsub float %95, %191
  %195 = fmul float %192, 0x3FE6412500000000
  %196 = call float @dx.op.tertiary.f32(i32 46, float 0x3FC201C260000000, float %193, float %195), !dx.precise !23
  %197 = call float @dx.op.tertiary.f32(i32 46, float 0x3FC4F9A940000000, float %194, float %196), !dx.precise !23
  %198 = fmul float %192, 0x3FA6EF50C0000000
  %199 = call float @dx.op.tertiary.f32(i32 46, float 0x3FEB826D00000000, float %193, float %198), !dx.precise !23
  %200 = call float @dx.op.tertiary.f32(i32 46, float 0x3FB874F000000000, float %194, float %199), !dx.precise !23
  %201 = fmul float %192, 0xBF76A24EE0000000
  %202 = call float @dx.op.tertiary.f32(i32 46, float 0x3F707CBD20000000, float %193, float %201), !dx.precise !23
  %203 = call float @dx.op.tertiary.f32(i32 46, float 0x3FF00625A0000000, float %194, float %202), !dx.precise !23
  br label %204
; <label>:204
  %205 = phi float [ %197, %105 ], [ %57, %0 ]
  %206 = phi float [ %200, %105 ], [ %60, %0 ]
  %207 = phi float [ %203, %105 ], [ %63, %0 ]
  %208 = call %dx.types.ResRet.i32 @dx.op.bufferLoad.i32(i32 68, %dx.types.Handle %2, i32 288, i32 undef)
  %209 = extractvalue %dx.types.ResRet.i32 %208, 0
  %210 = bitcast i32 %209 to float
  %211 = call i1 @dx.op.isSpecialFloat.f32(i32 10, float %210)
  %212 = fcmp ogt float %210, 0.000000e+00
  %213 = and i1 %211, %212
  %214 = select i1 %213, float %210, float 0x3FEF652BE0000000
  %215 = call %dx.types.ResRet.i32 @dx.op.bufferLoad.i32(i32 68, %dx.types.Handle %2, i32 308, i32 undef)
  %216 = extractvalue %dx.types.ResRet.i32 %215, 0
  %217 = bitcast i32 %216 to float
  %218 = call %dx.types.ResRet.i32 @dx.op.bufferLoad.i32(i32 68, %dx.types.Handle %2, i32 316, i32 undef)
  %219 = extractvalue %dx.types.ResRet.i32 %218, 0
  %220 = icmp ne i32 %219, 0
  %221 = call %dx.types.ResRet.i32 @dx.op.bufferLoad.i32(i32 68, %dx.types.Handle %2, i32 284, i32 undef)
  %222 = extractvalue %dx.types.ResRet.i32 %221, 0
  %223 = bitcast i32 %222 to float
  %224 = call %dx.types.ResRet.i32 @dx.op.bufferLoad.i32(i32 68, %dx.types.Handle %2, i32 320, i32 undef)
  %225 = extractvalue %dx.types.ResRet.i32 %224, 0
  %226 = bitcast i32 %225 to float
  %227 = call %dx.types.ResRet.i32 @dx.op.bufferLoad.i32(i32 68, %dx.types.Handle %2, i32 324, i32 undef)
  %228 = extractvalue %dx.types.ResRet.i32 %227, 0
  %229 = bitcast i32 %228 to float
  %230 = call %dx.types.ResRet.i32 @dx.op.bufferLoad.i32(i32 68, %dx.types.Handle %2, i32 332, i32 undef)
  %231 = extractvalue %dx.types.ResRet.i32 %230, 0
  %232 = bitcast i32 %231 to float
  %233 = call %dx.types.ResRet.i32 @dx.op.bufferLoad.i32(i32 68, %dx.types.Handle %2, i32 336, i32 undef)
  %234 = extractvalue %dx.types.ResRet.i32 %233, 0
  %235 = extractvalue %dx.types.ResRet.i32 %233, 1
  %236 = bitcast i32 %234 to float
  %237 = bitcast i32 %235 to float
  %238 = call %dx.types.ResRet.i32 @dx.op.bufferLoad.i32(i32 68, %dx.types.Handle %2, i32 344, i32 undef)
  %239 = extractvalue %dx.types.ResRet.i32 %238, 0
  %240 = extractvalue %dx.types.ResRet.i32 %238, 1
  %241 = bitcast i32 %239 to float
  %242 = bitcast i32 %240 to float
  %243 = call %dx.types.ResRet.i32 @dx.op.bufferLoad.i32(i32 68, %dx.types.Handle %2, i32 352, i32 undef)
  %244 = extractvalue %dx.types.ResRet.i32 %243, 0
  %245 = extractvalue %dx.types.ResRet.i32 %243, 1
  %246 = bitcast i32 %244 to float
  %247 = bitcast i32 %245 to float
  %248 = call %dx.types.ResRet.i32 @dx.op.bufferLoad.i32(i32 68, %dx.types.Handle %2, i32 364, i32 undef)
  %249 = extractvalue %dx.types.ResRet.i32 %248, 0
  %250 = bitcast i32 %249 to float
  %251 = extractvalue %dx.types.CBufRet.f32 %33, 2
  %252 = call float @dx.op.binary.f32(i32 35, float %251, float 4.000000e+01), !dx.precise !23
  %253 = call float @dx.op.binary.f32(i32 36, float %252, float 1.000000e+03), !dx.precise !23
  %254 = fadd float %253, 1.000000e+00
  %255 = extractvalue %dx.types.CBufRet.f32 %33, 1
  %256 = call float @dx.op.binary.f32(i32 35, float %255, float %254), !dx.precise !23
  %257 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %3, i32 1)
  %258 = extractvalue %dx.types.CBufRet.f32 %257, 0
  %259 = call float @dx.op.binary.f32(i32 35, float %258, float 0.000000e+00), !dx.precise !23
  %260 = icmp eq i32 %36, 2
  br i1 %260, label %261, label %2092
; <label>:261
  %262 = fmul float %214, 0xC00A9E6A00000000
  %263 = call float @dx.op.unary.f32(i32 21, float %262), !dx.precise !23
  %264 = fadd float %263, 0x3EB0C6F7A0000000
  %265 = fdiv float %256, %253
  %266 = call float @dx.op.binary.f32(i32 35, float %265, float %264), !dx.precise !23
  %267 = fmul float %214, 0x3FF8E76C80000000
  %268 = extractvalue %dx.types.CBufRet.f32 %257, 3
  %269 = call float @dx.op.binary.f32(i32 35, float %268, float 0x3F1A36E2E0000000), !dx.precise !23
  %270 = fmul float %267, %269
  %271 = extractvalue %dx.types.CBufRet.f32 %257, 1
  %272 = call float @dx.op.binary.f32(i32 35, float %271, float 0x3F1A36E2E0000000), !dx.precise !23
  %273 = extractvalue %dx.types.CBufRet.f32 %257, 2
  %274 = call float @dx.op.binary.f32(i32 35, float %273, float 0.000000e+00), !dx.precise !23
  %275 = call float @dx.op.binary.f32(i32 36, float %274, float 2.000000e+00), !dx.precise !23
  %276 = fmul float %275, 0x3FED70A3E0000000
  %277 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %3, i32 2)
  %278 = extractvalue %dx.types.CBufRet.f32 %277, 2
  %279 = call float @dx.op.binary.f32(i32 35, float %278, float 0.000000e+00), !dx.precise !23
  %280 = call float @dx.op.binary.f32(i32 36, float %279, float 1.500000e+00), !dx.precise !23
  %281 = fdiv float %217, 0x3FEDC28F60000000
  %282 = fmul float %281, 0x3FEBD70A40000000
  %283 = extractvalue %dx.types.CBufRet.f32 %277, 0
  %284 = call float @dx.op.binary.f32(i32 35, float %283, float 0.000000e+00), !dx.precise !23
  %285 = fmul float %282, %284
  %286 = extractvalue %dx.types.CBufRet.f32 %277, 1
  %287 = call float @dx.op.binary.f32(i32 35, float %286, float 0.000000e+00), !dx.precise !23
  %288 = call float @dx.op.binary.f32(i32 36, float %287, float 1.000000e+00), !dx.precise !23
  %289 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %3, i32 5)
  %290 = extractvalue %dx.types.CBufRet.f32 %289, 0
  %291 = fcmp ogt float %290, 0.000000e+00
  br i1 %291, label %292, label %303
; <label>:292
  %293 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %3, i32 4)
  %294 = extractvalue %dx.types.CBufRet.f32 %293, 0
  %295 = extractvalue %dx.types.CBufRet.f32 %293, 1
  %296 = extractvalue %dx.types.CBufRet.f32 %293, 2
  %297 = extractvalue %dx.types.CBufRet.f32 %293, 3
  %298 = extractvalue %dx.types.CBufRet.f32 %289, 1
  %299 = extractvalue %dx.types.CBufRet.f32 %289, 2
  %300 = extractvalue %dx.types.CBufRet.f32 %289, 3
  %301 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %3, i32 6)
  %302 = extractvalue %dx.types.CBufRet.f32 %301, 2
  br label %303
; <label>:303
  %304 = phi float [ %294, %292 ], [ 0x3FE461F5E0000000, %261 ]
  %305 = phi float [ %297, %292 ], [ 0x3FD0D01480000000, %261 ]
  %306 = phi float [ %299, %292 ], [ 0.000000e+00, %261 ]
  %307 = phi float [ %295, %292 ], [ 0x3FC282CE80000000, %261 ]
  %308 = phi float [ %290, %292 ], [ 0x3FE5B22900000000, %261 ]
  %309 = phi float [ %300, %292 ], [ 0x3F9CBF1680000000, %261 ]
  %310 = phi float [ %296, %292 ], [ 0x3FC59DE440000000, %261 ]
  %311 = phi float [ %298, %292 ], [ 0x3FAE5CCB60000000, %261 ]
  %312 = phi float [ %302, %292 ], [ 0x3FF0F9CB80000000, %261 ]
  %313 = fmul float %205, 0x3FF7391880000000
  %314 = call float @dx.op.tertiary.f32(i32 46, float 0xBFCE45FC00000000, float %206, float %313), !dx.precise !23
  %315 = call float @dx.op.tertiary.f32(i32 46, float 0xBFCB82C780000000, float %207, float %314), !dx.precise !23
  %316 = fmul float %205, 0xBFB3990600000000
  %317 = call float @dx.op.tertiary.f32(i32 46, float 0x3FF2D1D640000000, float %206, float %316), !dx.precise !23
  %318 = call float @dx.op.tertiary.f32(i32 46, float 0xBFB9845C60000000, float %207, float %317), !dx.precise !23
  %319 = fmul float %205, 0x3F81080E80000000
  %320 = call float @dx.op.tertiary.f32(i32 46, float 0xBF78B57B80000000, float %206, float %319), !dx.precise !23
  %321 = call float @dx.op.tertiary.f32(i32 46, float 0x3FEFED4AC0000000, float %207, float %320), !dx.precise !23
  %322 = fdiv float %259, 0x3FC70A3D80000000
  %323 = fdiv float %263, %266
  %324 = fsub float %272, %270
  %325 = fadd float %276, -1.000000e+00
  %326 = fmul float %270, %325
  %327 = fcmp ogt float %280, 0.000000e+00
  br i1 %327, label %328, label %333
; <label>:328
  %329 = call float @dx.op.unary.f32(i32 23, float %280), !dx.precise !23
  %330 = fmul float %329, 2.000000e+00
  %331 = fsub float 3.000000e+00, %330
  %332 = fmul float %331, 0x3FF3C37740000000
  br label %333
; <label>:333
  %334 = phi float [ %332, %328 ], [ 1.000000e+00, %303 ]
  %335 = fdiv float 1.000000e+00, %334
  %336 = fdiv float %266, %263
  %337 = fmul float %270, 0x40204906E0000000
  %338 = fcmp une float %324, 0.000000e+00
  %339 = fmul float %324, 0x40193271A0000000
  %340 = fadd float %337, %339
  %341 = select i1 %338, float %340, float %337
  %342 = fadd float %336, -1.000000e+00
  %343 = call float @dx.op.unary.f32(i32 21, float %341), !dx.precise !23
  %344 = fadd float %343, -1.000000e+00
  %345 = call float @dx.op.binary.f32(i32 36, float %344, float %342), !dx.precise !23
  %346 = fdiv float 1.000000e+00, %345
  %347 = fmul float %344, %346
  %348 = call float @dx.op.unary.f32(i32 23, float %347), !dx.precise !23
  %349 = fmul float %348, 0x3FD73C5A00000000
  %350 = fadd float %349, 0x3FDE8C0900000000
  %351 = call float @dx.op.binary.f32(i32 35, float %350, float -8.500000e+00), !dx.precise !23
  %352 = call float @dx.op.binary.f32(i32 36, float %351, float 8.500000e+00), !dx.precise !23
  %353 = fmul float %352, %352
  %354 = fmul float %353, 0x3FA2B0B100000000
  %355 = fadd float %354, 0x3FD97C9BC0000000
  %356 = fmul float %353, %355
  %357 = fadd float %356, 0x3FF20DE0A0000000
  %358 = fmul float %352, %357
  %359 = fmul float %353, 0x3F8158C5A0000000
  %360 = fadd float %359, 0x3FD0C36120000000
  %361 = fmul float %353, %360
  %362 = fadd float %361, 1.000000e+00
  %363 = fdiv float %358, %362
  %364 = fmul float %363, -2.000000e+00
  %365 = fmul float %364, 0x3FF7154760000000
  %366 = call float @dx.op.unary.f32(i32 21, float %365), !dx.precise !23
  %367 = fadd float %366, 1.000000e+00
  %368 = fdiv float 1.000000e+00, %367
  %369 = fadd float %349, 0xBFDE8C0900000000
  %370 = call float @dx.op.binary.f32(i32 35, float %369, float -8.500000e+00), !dx.precise !23
  %371 = call float @dx.op.binary.f32(i32 36, float %370, float 8.500000e+00), !dx.precise !23
  %372 = fmul float %371, %371
  %373 = fmul float %372, 0x3FA2B0B100000000
  %374 = fadd float %373, 0x3FD97C9BC0000000
  %375 = fmul float %372, %374
  %376 = fadd float %375, 0x3FF20DE0A0000000
  %377 = fmul float %371, %376
  %378 = fmul float %372, 0x3F8158C5A0000000
  %379 = fadd float %378, 0x3FD0C36120000000
  %380 = fmul float %372, %379
  %381 = fadd float %380, 1.000000e+00
  %382 = fdiv float %377, %381
  %383 = fmul float %382, -2.000000e+00
  %384 = fmul float %383, 0x3FF7154760000000
  %385 = call float @dx.op.unary.f32(i32 21, float %384), !dx.precise !23
  %386 = fadd float %385, 1.000000e+00
  %387 = fdiv float 1.000000e+00, %386
  %388 = fsub float -0.000000e+00, %350
  %389 = call float @dx.op.binary.f32(i32 35, float %388, float -8.500000e+00), !dx.precise !23
  %390 = call float @dx.op.binary.f32(i32 36, float %389, float 8.500000e+00), !dx.precise !23
  %391 = fmul float %390, %390
  %392 = fmul float %391, 0x3FA2B0B100000000
  %393 = fadd float %392, 0x3FD97C9BC0000000
  %394 = fmul float %391, %393
  %395 = fadd float %394, 0x3FF20DE0A0000000
  %396 = fmul float %390, %395
  %397 = fmul float %391, 0x3F8158C5A0000000
  %398 = fadd float %397, 0x3FD0C36120000000
  %399 = fmul float %391, %398
  %400 = fadd float %399, 1.000000e+00
  %401 = fdiv float %396, %400
  %402 = fmul float %401, -2.000000e+00
  %403 = fmul float %402, 0x3FF7154760000000
  %404 = call float @dx.op.unary.f32(i32 21, float %403), !dx.precise !23
  %405 = fadd float %404, 1.000000e+00
  %406 = fdiv float 1.000000e+00, %405
  %407 = fsub float -0.000000e+00, %369
  %408 = call float @dx.op.binary.f32(i32 35, float %407, float -8.500000e+00), !dx.precise !23
  %409 = call float @dx.op.binary.f32(i32 36, float %408, float 8.500000e+00), !dx.precise !23
  %410 = fmul float %409, %409
  %411 = fmul float %410, 0x3FA2B0B100000000
  %412 = fadd float %411, 0x3FD97C9BC0000000
  %413 = fmul float %410, %412
  %414 = fadd float %413, 0x3FF20DE0A0000000
  %415 = fmul float %409, %414
  %416 = fmul float %410, 0x3F8158C5A0000000
  %417 = fadd float %416, 0x3FD0C36120000000
  %418 = fmul float %410, %417
  %419 = fadd float %418, 1.000000e+00
  %420 = fdiv float %415, %419
  %421 = fmul float %420, -2.000000e+00
  %422 = fmul float %421, 0x3FF7154760000000
  %423 = call float @dx.op.unary.f32(i32 21, float %422), !dx.precise !23
  %424 = fadd float %423, 1.000000e+00
  %425 = fdiv float 1.000000e+00, %424
  %426 = fmul float %344, %368
  %427 = fmul float %345, %387
  %428 = fsub float %426, %427
  %429 = fdiv float 1.000000e+00, %428
  %430 = fsub float %344, %342
  %431 = fmul float %430, %429
  %432 = fcmp oge float %344, %342
  %433 = fmul float %342, %425
  %434 = fsub float %342, %427
  %435 = select i1 %432, float %433, float %434
  %436 = fmul float %344, %406
  %437 = fsub float %435, %436
  %438 = fmul float %429, %437
  %439 = fmul float %308, %312
  %440 = fmul float %309, %311
  %441 = fsub float %439, %440
  %442 = fmul float %305, %312
  %443 = fmul float %306, %311
  %444 = fsub float %442, %443
  %445 = fsub float -0.000000e+00, %444
  %446 = fmul float %305, %309
  %447 = fmul float %306, %308
  %448 = fsub float %446, %447
  %449 = fmul float %307, %312
  %450 = fmul float %309, %310
  %451 = fsub float %449, %450
  %452 = fmul float %304, %312
  %453 = fmul float %306, %310
  %454 = fsub float %452, %453
  %455 = fmul float %304, %309
  %456 = fmul float %306, %307
  %457 = fsub float %455, %456
  %458 = fmul float %307, %311
  %459 = fmul float %308, %310
  %460 = fsub float %458, %459
  %461 = fmul float %304, %311
  %462 = fmul float %305, %310
  %463 = fsub float %461, %462
  %464 = fmul float %304, %308
  %465 = fmul float %305, %307
  %466 = fsub float %464, %465
  %467 = fmul float %304, %441
  %468 = fmul float %307, %445
  %469 = fadd float %467, %468
  %470 = fmul float %310, %448
  %471 = fadd float %470, %469
  %472 = fcmp une float %471, 0.000000e+00
  %473 = fdiv float 1.000000e+00, %471
  %474 = select i1 %472, float %473, float 0.000000e+00
  %475 = fmul float %441, %474
  %476 = fmul float %451, %474
  %477 = fsub float -0.000000e+00, %476
  %478 = fmul float %460, %474
  %479 = fmul float %474, %445
  %480 = fmul float %454, %474
  %481 = fmul float %463, %474
  %482 = fsub float -0.000000e+00, %481
  %483 = fmul float %448, %474
  %484 = fmul float %457, %474
  %485 = fsub float -0.000000e+00, %484
  %486 = fmul float %466, %474
  %487 = fmul float %475, 0x3FFD107080000000
  %488 = call float @dx.op.tertiary.f32(i32 46, float %477, float 0x3FD831E7A0000000, float %487), !dx.precise !23
  %489 = call float @dx.op.tertiary.f32(i32 46, float %478, float 0xBF8FA651A0000000, float %488), !dx.precise !23
  %490 = fmul float %475, 0xBFF0725F80000000
  %491 = call float @dx.op.tertiary.f32(i32 46, float %477, float 0x3FE436CF80000000, float %490), !dx.precise !23
  %492 = call float @dx.op.tertiary.f32(i32 46, float %478, float 0xBFA1C24860000000, float %491), !dx.precise !23
  %493 = fmul float %475, 0x3FC4B80320000000
  %494 = call float @dx.op.tertiary.f32(i32 46, float %477, float 0xBF83F0CF20000000, float %493), !dx.precise !23
  %495 = call float @dx.op.tertiary.f32(i32 46, float %478, float 0x3FF23A26A0000000, float %494), !dx.precise !23
  %496 = fmul float %479, 0x3FFD107080000000
  %497 = call float @dx.op.tertiary.f32(i32 46, float %480, float 0x3FD831E7A0000000, float %496), !dx.precise !23
  %498 = call float @dx.op.tertiary.f32(i32 46, float %482, float 0xBF8FA651A0000000, float %497), !dx.precise !23
  %499 = fmul float %479, 0xBFF0725F80000000
  %500 = call float @dx.op.tertiary.f32(i32 46, float %480, float 0x3FE436CF80000000, float %499), !dx.precise !23
  %501 = call float @dx.op.tertiary.f32(i32 46, float %482, float 0xBFA1C24860000000, float %500), !dx.precise !23
  %502 = fmul float %479, 0x3FC4B80320000000
  %503 = call float @dx.op.tertiary.f32(i32 46, float %480, float 0xBF83F0CF20000000, float %502), !dx.precise !23
  %504 = call float @dx.op.tertiary.f32(i32 46, float %482, float 0x3FF23A26A0000000, float %503), !dx.precise !23
  %505 = fmul float %483, 0x3FFD107080000000
  %506 = call float @dx.op.tertiary.f32(i32 46, float %485, float 0x3FD831E7A0000000, float %505), !dx.precise !23
  %507 = call float @dx.op.tertiary.f32(i32 46, float %486, float 0xBF8FA651A0000000, float %506), !dx.precise !23
  %508 = fmul float %483, 0xBFF0725F80000000
  %509 = call float @dx.op.tertiary.f32(i32 46, float %485, float 0x3FE436CF80000000, float %508), !dx.precise !23
  %510 = call float @dx.op.tertiary.f32(i32 46, float %486, float 0xBFA1C24860000000, float %509), !dx.precise !23
  %511 = fmul float %483, 0x3FC4B80320000000
  %512 = call float @dx.op.tertiary.f32(i32 46, float %485, float 0xBF83F0CF20000000, float %511), !dx.precise !23
  %513 = call float @dx.op.tertiary.f32(i32 46, float %486, float 0x3FF23A26A0000000, float %512), !dx.precise !23
  %514 = fmul float %315, %322
  %515 = fmul float %318, %322
  %516 = fmul float %321, %322
  %517 = fmul float %514, 0x3FDC9B5380000000
  %518 = call float @dx.op.tertiary.f32(i32 46, float 0x3FE0114A40000000, float %515, float %517), !dx.precise !23
  %519 = call float @dx.op.tertiary.f32(i32 46, float 0x3FAA10BB40000000, float %516, float %518), !dx.precise !23
  %520 = fmul float %514, 0x3FC402A1C0000000
  %521 = call float @dx.op.tertiary.f32(i32 46, float 0x3FE88F62A0000000, float %515, float %520), !dx.precise !23
  %522 = call float @dx.op.tertiary.f32(i32 46, float 0x3FB37FA500000000, float %516, float %521), !dx.precise !23
  %523 = fmul float %514, 0x3F78FB7540000000
  %524 = call float @dx.op.tertiary.f32(i32 46, float 0x3FA0113EC0000000, float %515, float %523), !dx.precise !23
  %525 = call float @dx.op.tertiary.f32(i32 46, float 0x3FEECCF580000000, float %516, float %524), !dx.precise !23
  %526 = call float @dx.op.binary.f32(i32 36, float %522, float %525), !dx.precise !23
  %527 = call float @dx.op.binary.f32(i32 36, float %519, float %526), !dx.precise !23
  %528 = fcmp olt float %527, 0.000000e+00
  br i1 %528, label %529, label %542, !dx.controlflow.hints !24
; <label>:529
  %530 = call float @dx.op.dot3.f32(i32 55, float 0x3FDC457920000000, float 0x3FE17FFCE0000000, float 0x3F875198A0000000, float %519, float %522, float %525), !dx.precise !23
  %531 = fcmp ogt float %530, 0.000000e+00
  br i1 %531, label %532, label %542
; <label>:532
  %533 = fsub float %519, %527
  %534 = fsub float %522, %527
  %535 = fsub float %525, %527
  %536 = fsub float %530, %527
  %537 = call float @dx.op.binary.f32(i32 35, float %536, float 0x3810000000000000), !dx.precise !23
  %538 = fdiv float %530, %537
  %539 = fmul float %533, %538
  %540 = fmul float %534, %538
  %541 = fmul float %535, %538
  br label %542
; <label>:542
  %543 = phi float [ %519, %333 ], [ %539, %532 ], [ 0.000000e+00, %529 ]
  %544 = phi float [ %522, %333 ], [ %540, %532 ], [ 0.000000e+00, %529 ]
  %545 = phi float [ %525, %333 ], [ %541, %532 ], [ 0.000000e+00, %529 ]
  %546 = fcmp oeq float %543, 0.000000e+00
  %547 = fcmp oeq float %544, 0.000000e+00
  %548 = fcmp oeq float %545, 0.000000e+00
  %549 = and i1 %546, %547
  %550 = and i1 %549, %548
  br i1 %550, label %1867, label %551
; <label>:551
  %552 = fcmp ogt float %543, 0.000000e+00
  %553 = fcmp ogt float %544, 0.000000e+00
  %554 = fcmp ogt float %545, 0.000000e+00
  %555 = select i1 %552, float %543, float 1.000000e+00
  %556 = select i1 %553, float %544, float 1.000000e+00
  %557 = select i1 %554, float %545, float 1.000000e+00
  %558 = call float @dx.op.unary.f32(i32 23, float %555), !dx.precise !23
  %559 = call float @dx.op.unary.f32(i32 23, float %556), !dx.precise !23
  %560 = call float @dx.op.unary.f32(i32 23, float %557), !dx.precise !23
  %561 = fmul float %270, %558
  %562 = fmul float %270, %559
  %563 = fmul float %270, %560
  br i1 %338, label %564, label %570
; <label>:564
  %565 = fcmp ogt float %558, 0.000000e+00
  %566 = fcmp ogt float %559, 0.000000e+00
  %567 = fcmp ogt float %560, 0.000000e+00
  %568 = or i1 %565, %566
  %569 = or i1 %568, %567
  br i1 %569, label %578, label %570
; <label>:570
  %571 = fcmp une float %326, 0.000000e+00
  br i1 %571, label %572, label %735
; <label>:572
  %573 = fcmp olt float %558, 0.000000e+00
  %574 = fcmp olt float %559, 0.000000e+00
  %575 = fcmp olt float %560, 0.000000e+00
  %576 = or i1 %573, %574
  %577 = or i1 %576, %575
  br i1 %577, label %578, label %735, !dx.controlflow.hints !25
; <label>:578
  %579 = call float @dx.op.unary.f32(i32 6, float %558), !dx.precise !23
  %580 = call float @dx.op.unary.f32(i32 6, float %559), !dx.precise !23
  %581 = call float @dx.op.unary.f32(i32 6, float %560), !dx.precise !23
  %582 = fcmp ogt float %579, 0.000000e+00
  %583 = fcmp ogt float %580, 0.000000e+00
  %584 = fcmp ogt float %581, 0.000000e+00
  %585 = select i1 %582, float %579, float 1.000000e+00
  %586 = select i1 %583, float %580, float 1.000000e+00
  %587 = select i1 %584, float %581, float 1.000000e+00
  %588 = fmul float %585, 0x3FE1455720000000
  %589 = fmul float %586, 0x3FE1455720000000
  %590 = fmul float %587, 0x3FE1455720000000
  %591 = call float @dx.op.unary.f32(i32 23, float %588), !dx.precise !23
  %592 = call float @dx.op.unary.f32(i32 23, float %589), !dx.precise !23
  %593 = call float @dx.op.unary.f32(i32 23, float %590), !dx.precise !23
  %594 = fmul float %591, 0x3FE8212280000000
  %595 = fmul float %592, 0x3FE8212280000000
  %596 = fmul float %593, 0x3FE8212280000000
  %597 = fadd float %594, 0x3FCD6A6760000000
  %598 = fadd float %595, 0x3FCD6A6760000000
  %599 = fadd float %596, 0x3FCD6A6760000000
  %600 = call float @dx.op.binary.f32(i32 35, float %597, float -8.500000e+00), !dx.precise !23
  %601 = call float @dx.op.binary.f32(i32 35, float %598, float -8.500000e+00), !dx.precise !23
  %602 = call float @dx.op.binary.f32(i32 35, float %599, float -8.500000e+00), !dx.precise !23
  %603 = call float @dx.op.binary.f32(i32 36, float %600, float 8.500000e+00), !dx.precise !23
  %604 = call float @dx.op.binary.f32(i32 36, float %601, float 8.500000e+00), !dx.precise !23
  %605 = call float @dx.op.binary.f32(i32 36, float %602, float 8.500000e+00), !dx.precise !23
  %606 = fmul float %603, %603
  %607 = fmul float %604, %604
  %608 = fmul float %605, %605
  %609 = fmul float %606, 0x3FA2B0B100000000
  %610 = fmul float %607, 0x3FA2B0B100000000
  %611 = fmul float %608, 0x3FA2B0B100000000
  %612 = fadd float %609, 0x3FD97C9BC0000000
  %613 = fadd float %610, 0x3FD97C9BC0000000
  %614 = fadd float %611, 0x3FD97C9BC0000000
  %615 = fmul float %606, %612
  %616 = fmul float %607, %613
  %617 = fmul float %608, %614
  %618 = fadd float %615, 0x3FF20DE0A0000000
  %619 = fadd float %616, 0x3FF20DE0A0000000
  %620 = fadd float %617, 0x3FF20DE0A0000000
  %621 = fmul float %603, %618
  %622 = fmul float %604, %619
  %623 = fmul float %605, %620
  %624 = fmul float %606, 0x3F8158C5A0000000
  %625 = fmul float %607, 0x3F8158C5A0000000
  %626 = fmul float %608, 0x3F8158C5A0000000
  %627 = fadd float %624, 0x3FD0C36120000000
  %628 = fadd float %625, 0x3FD0C36120000000
  %629 = fadd float %626, 0x3FD0C36120000000
  %630 = fmul float %606, %627
  %631 = fmul float %607, %628
  %632 = fmul float %608, %629
  %633 = fadd float %630, 1.000000e+00
  %634 = fadd float %631, 1.000000e+00
  %635 = fadd float %632, 1.000000e+00
  %636 = fdiv float %621, %633
  %637 = fdiv float %622, %634
  %638 = fdiv float %623, %635
  %639 = fmul float %636, -2.000000e+00
  %640 = fmul float %637, -2.000000e+00
  %641 = fmul float %638, -2.000000e+00
  %642 = fmul float %639, 0x3FF7154760000000
  %643 = fmul float %640, 0x3FF7154760000000
  %644 = fmul float %641, 0x3FF7154760000000
  %645 = call float @dx.op.unary.f32(i32 21, float %642), !dx.precise !23
  %646 = call float @dx.op.unary.f32(i32 21, float %643), !dx.precise !23
  %647 = call float @dx.op.unary.f32(i32 21, float %644), !dx.precise !23
  %648 = fadd float %645, 1.000000e+00
  %649 = fadd float %646, 1.000000e+00
  %650 = fadd float %647, 1.000000e+00
  %651 = fdiv float 1.000000e+00, %648
  %652 = fdiv float 1.000000e+00, %649
  %653 = fdiv float 1.000000e+00, %650
  %654 = fmul float %585, %651
  %655 = fmul float %586, %652
  %656 = fmul float %587, %653
  %657 = fadd float %594, 0xBFCD6A6760000000
  %658 = fadd float %595, 0xBFCD6A6760000000
  %659 = fadd float %596, 0xBFCD6A6760000000
  %660 = call float @dx.op.binary.f32(i32 35, float %657, float -8.500000e+00), !dx.precise !23
  %661 = call float @dx.op.binary.f32(i32 35, float %658, float -8.500000e+00), !dx.precise !23
  %662 = call float @dx.op.binary.f32(i32 35, float %659, float -8.500000e+00), !dx.precise !23
  %663 = call float @dx.op.binary.f32(i32 36, float %660, float 8.500000e+00), !dx.precise !23
  %664 = call float @dx.op.binary.f32(i32 36, float %661, float 8.500000e+00), !dx.precise !23
  %665 = call float @dx.op.binary.f32(i32 36, float %662, float 8.500000e+00), !dx.precise !23
  %666 = fmul float %663, %663
  %667 = fmul float %664, %664
  %668 = fmul float %665, %665
  %669 = fmul float %666, 0x3FA2B0B100000000
  %670 = fmul float %667, 0x3FA2B0B100000000
  %671 = fmul float %668, 0x3FA2B0B100000000
  %672 = fadd float %669, 0x3FD97C9BC0000000
  %673 = fadd float %670, 0x3FD97C9BC0000000
  %674 = fadd float %671, 0x3FD97C9BC0000000
  %675 = fmul float %666, %672
  %676 = fmul float %667, %673
  %677 = fmul float %668, %674
  %678 = fadd float %675, 0x3FF20DE0A0000000
  %679 = fadd float %676, 0x3FF20DE0A0000000
  %680 = fadd float %677, 0x3FF20DE0A0000000
  %681 = fmul float %663, %678
  %682 = fmul float %664, %679
  %683 = fmul float %665, %680
  %684 = fmul float %666, 0x3F8158C5A0000000
  %685 = fmul float %667, 0x3F8158C5A0000000
  %686 = fmul float %668, 0x3F8158C5A0000000
  %687 = fadd float %684, 0x3FD0C36120000000
  %688 = fadd float %685, 0x3FD0C36120000000
  %689 = fadd float %686, 0x3FD0C36120000000
  %690 = fmul float %666, %687
  %691 = fmul float %667, %688
  %692 = fmul float %668, %689
  %693 = fadd float %690, 1.000000e+00
  %694 = fadd float %691, 1.000000e+00
  %695 = fadd float %692, 1.000000e+00
  %696 = fdiv float %681, %693
  %697 = fdiv float %682, %694
  %698 = fdiv float %683, %695
  %699 = fmul float %696, -2.000000e+00
  %700 = fmul float %697, -2.000000e+00
  %701 = fmul float %698, -2.000000e+00
  %702 = fmul float %699, 0x3FF7154760000000
  %703 = fmul float %700, 0x3FF7154760000000
  %704 = fmul float %701, 0x3FF7154760000000
  %705 = call float @dx.op.unary.f32(i32 21, float %702), !dx.precise !23
  %706 = call float @dx.op.unary.f32(i32 21, float %703), !dx.precise !23
  %707 = call float @dx.op.unary.f32(i32 21, float %704), !dx.precise !23
  %708 = fadd float %705, 1.000000e+00
  %709 = fadd float %706, 1.000000e+00
  %710 = fadd float %707, 1.000000e+00
  %711 = fdiv float 1.000000e+00, %708
  %712 = fdiv float 1.000000e+00, %709
  %713 = fdiv float 1.000000e+00, %710
  %714 = fmul float %711, 0x3FFDA532E0000000
  %715 = fmul float %712, 0x3FFDA532E0000000
  %716 = fmul float %713, 0x3FFDA532E0000000
  %717 = fsub float %654, %714
  %718 = fsub float %655, %715
  %719 = fsub float %656, %716
  %720 = select i1 %582, float %717, float 0.000000e+00
  %721 = select i1 %583, float %718, float 0.000000e+00
  %722 = select i1 %584, float %719, float 0.000000e+00
  %723 = fcmp oge float %558, 0.000000e+00
  %724 = fcmp oge float %559, 0.000000e+00
  %725 = fcmp oge float %560, 0.000000e+00
  %726 = select i1 %723, float %324, float %326
  %727 = select i1 %724, float %324, float %326
  %728 = select i1 %725, float %324, float %326
  %729 = fmul float %726, %720
  %730 = fmul float %727, %721
  %731 = fmul float %728, %722
  %732 = fadd float %561, %729
  %733 = fadd float %562, %730
  %734 = fadd float %563, %731
  br label %735
; <label>:735
  %736 = phi float [ %732, %578 ], [ %561, %572 ], [ %561, %570 ]
  %737 = phi float [ %733, %578 ], [ %562, %572 ], [ %562, %570 ]
  %738 = phi float [ %734, %578 ], [ %563, %572 ], [ %563, %570 ]
  br i1 %327, label %739, label %893
; <label>:739
  %740 = fcmp olt float %558, 0.000000e+00
  %741 = fcmp olt float %559, 0.000000e+00
  %742 = fcmp olt float %560, 0.000000e+00
  %743 = or i1 %740, %741
  %744 = or i1 %743, %742
  br i1 %744, label %745, label %893, !dx.controlflow.hints !26
; <label>:745
  %746 = fsub float -0.000000e+00, %558
  %747 = fsub float -0.000000e+00, %559
  %748 = fsub float -0.000000e+00, %560
  %749 = fcmp olt float %558, -0.000000e+00
  %750 = fcmp olt float %559, -0.000000e+00
  %751 = fcmp olt float %560, -0.000000e+00
  %752 = select i1 %749, float %746, float 1.000000e+00
  %753 = select i1 %750, float %747, float 1.000000e+00
  %754 = select i1 %751, float %748, float 1.000000e+00
  %755 = fmul float %335, %752
  %756 = fmul float %335, %753
  %757 = fmul float %335, %754
  %758 = call float @dx.op.unary.f32(i32 23, float %755), !dx.precise !23
  %759 = call float @dx.op.unary.f32(i32 23, float %756), !dx.precise !23
  %760 = call float @dx.op.unary.f32(i32 23, float %757), !dx.precise !23
  %761 = fmul float %758, 0x3FE8212280000000
  %762 = fmul float %759, 0x3FE8212280000000
  %763 = fmul float %760, 0x3FE8212280000000
  %764 = fadd float %761, 0x3FCD6A6760000000
  %765 = fadd float %762, 0x3FCD6A6760000000
  %766 = fadd float %763, 0x3FCD6A6760000000
  %767 = call float @dx.op.binary.f32(i32 35, float %764, float -8.500000e+00), !dx.precise !23
  %768 = call float @dx.op.binary.f32(i32 35, float %765, float -8.500000e+00), !dx.precise !23
  %769 = call float @dx.op.binary.f32(i32 35, float %766, float -8.500000e+00), !dx.precise !23
  %770 = call float @dx.op.binary.f32(i32 36, float %767, float 8.500000e+00), !dx.precise !23
  %771 = call float @dx.op.binary.f32(i32 36, float %768, float 8.500000e+00), !dx.precise !23
  %772 = call float @dx.op.binary.f32(i32 36, float %769, float 8.500000e+00), !dx.precise !23
  %773 = fmul float %770, %770
  %774 = fmul float %771, %771
  %775 = fmul float %772, %772
  %776 = fmul float %773, 0x3FA2B0B100000000
  %777 = fmul float %774, 0x3FA2B0B100000000
  %778 = fmul float %775, 0x3FA2B0B100000000
  %779 = fadd float %776, 0x3FD97C9BC0000000
  %780 = fadd float %777, 0x3FD97C9BC0000000
  %781 = fadd float %778, 0x3FD97C9BC0000000
  %782 = fmul float %773, %779
  %783 = fmul float %774, %780
  %784 = fmul float %775, %781
  %785 = fadd float %782, 0x3FF20DE0A0000000
  %786 = fadd float %783, 0x3FF20DE0A0000000
  %787 = fadd float %784, 0x3FF20DE0A0000000
  %788 = fmul float %770, %785
  %789 = fmul float %771, %786
  %790 = fmul float %772, %787
  %791 = fmul float %773, 0x3F8158C5A0000000
  %792 = fmul float %774, 0x3F8158C5A0000000
  %793 = fmul float %775, 0x3F8158C5A0000000
  %794 = fadd float %791, 0x3FD0C36120000000
  %795 = fadd float %792, 0x3FD0C36120000000
  %796 = fadd float %793, 0x3FD0C36120000000
  %797 = fmul float %773, %794
  %798 = fmul float %774, %795
  %799 = fmul float %775, %796
  %800 = fadd float %797, 1.000000e+00
  %801 = fadd float %798, 1.000000e+00
  %802 = fadd float %799, 1.000000e+00
  %803 = fdiv float %788, %800
  %804 = fdiv float %789, %801
  %805 = fdiv float %790, %802
  %806 = fmul float %803, -2.000000e+00
  %807 = fmul float %804, -2.000000e+00
  %808 = fmul float %805, -2.000000e+00
  %809 = fmul float %806, 0x3FF7154760000000
  %810 = fmul float %807, 0x3FF7154760000000
  %811 = fmul float %808, 0x3FF7154760000000
  %812 = call float @dx.op.unary.f32(i32 21, float %809), !dx.precise !23
  %813 = call float @dx.op.unary.f32(i32 21, float %810), !dx.precise !23
  %814 = call float @dx.op.unary.f32(i32 21, float %811), !dx.precise !23
  %815 = fadd float %812, 1.000000e+00
  %816 = fadd float %813, 1.000000e+00
  %817 = fadd float %814, 1.000000e+00
  %818 = fdiv float 1.000000e+00, %815
  %819 = fdiv float 1.000000e+00, %816
  %820 = fdiv float 1.000000e+00, %817
  %821 = fmul float %752, %818
  %822 = fmul float %753, %819
  %823 = fmul float %754, %820
  %824 = fadd float %761, 0xBFCD6A6760000000
  %825 = fadd float %762, 0xBFCD6A6760000000
  %826 = fadd float %763, 0xBFCD6A6760000000
  %827 = call float @dx.op.binary.f32(i32 35, float %824, float -8.500000e+00), !dx.precise !23
  %828 = call float @dx.op.binary.f32(i32 35, float %825, float -8.500000e+00), !dx.precise !23
  %829 = call float @dx.op.binary.f32(i32 35, float %826, float -8.500000e+00), !dx.precise !23
  %830 = call float @dx.op.binary.f32(i32 36, float %827, float 8.500000e+00), !dx.precise !23
  %831 = call float @dx.op.binary.f32(i32 36, float %828, float 8.500000e+00), !dx.precise !23
  %832 = call float @dx.op.binary.f32(i32 36, float %829, float 8.500000e+00), !dx.precise !23
  %833 = fmul float %830, %830
  %834 = fmul float %831, %831
  %835 = fmul float %832, %832
  %836 = fmul float %833, 0x3FA2B0B100000000
  %837 = fmul float %834, 0x3FA2B0B100000000
  %838 = fmul float %835, 0x3FA2B0B100000000
  %839 = fadd float %836, 0x3FD97C9BC0000000
  %840 = fadd float %837, 0x3FD97C9BC0000000
  %841 = fadd float %838, 0x3FD97C9BC0000000
  %842 = fmul float %833, %839
  %843 = fmul float %834, %840
  %844 = fmul float %835, %841
  %845 = fadd float %842, 0x3FF20DE0A0000000
  %846 = fadd float %843, 0x3FF20DE0A0000000
  %847 = fadd float %844, 0x3FF20DE0A0000000
  %848 = fmul float %830, %845
  %849 = fmul float %831, %846
  %850 = fmul float %832, %847
  %851 = fmul float %833, 0x3F8158C5A0000000
  %852 = fmul float %834, 0x3F8158C5A0000000
  %853 = fmul float %835, 0x3F8158C5A0000000
  %854 = fadd float %851, 0x3FD0C36120000000
  %855 = fadd float %852, 0x3FD0C36120000000
  %856 = fadd float %853, 0x3FD0C36120000000
  %857 = fmul float %833, %854
  %858 = fmul float %834, %855
  %859 = fmul float %835, %856
  %860 = fadd float %857, 1.000000e+00
  %861 = fadd float %858, 1.000000e+00
  %862 = fadd float %859, 1.000000e+00
  %863 = fdiv float %848, %860
  %864 = fdiv float %849, %861
  %865 = fdiv float %850, %862
  %866 = fmul float %863, -2.000000e+00
  %867 = fmul float %864, -2.000000e+00
  %868 = fmul float %865, -2.000000e+00
  %869 = fmul float %866, 0x3FF7154760000000
  %870 = fmul float %867, 0x3FF7154760000000
  %871 = fmul float %868, 0x3FF7154760000000
  %872 = call float @dx.op.unary.f32(i32 21, float %869), !dx.precise !23
  %873 = call float @dx.op.unary.f32(i32 21, float %870), !dx.precise !23
  %874 = call float @dx.op.unary.f32(i32 21, float %871), !dx.precise !23
  %875 = fadd float %872, 1.000000e+00
  %876 = fadd float %873, 1.000000e+00
  %877 = fadd float %874, 1.000000e+00
  %878 = fdiv float 1.000000e+00, %875
  %879 = fdiv float 1.000000e+00, %876
  %880 = fdiv float 1.000000e+00, %877
  %881 = fmul float %334, %878
  %882 = fmul float %334, %879
  %883 = fmul float %334, %880
  %884 = fsub float %821, %881
  %885 = fsub float %822, %882
  %886 = fsub float %823, %883
  %887 = select i1 %749, float %884, float 0.000000e+00
  %888 = select i1 %750, float %885, float 0.000000e+00
  %889 = select i1 %751, float %886, float 0.000000e+00
  %890 = fsub float %736, %887
  %891 = fsub float %737, %888
  %892 = fsub float %738, %889
  br label %893
; <label>:893
  %894 = phi float [ %890, %745 ], [ %736, %739 ], [ %736, %735 ]
  %895 = phi float [ %891, %745 ], [ %737, %739 ], [ %737, %735 ]
  %896 = phi float [ %892, %745 ], [ %738, %739 ], [ %738, %735 ]
  %897 = and i1 %552, %553
  %898 = and i1 %897, %554
  br i1 %898, label %899, label %908
; <label>:899
  %900 = fcmp oge float %894, %341
  %901 = fcmp oge float %895, %341
  %902 = fcmp oge float %896, %341
  %903 = and i1 %900, %901
  %904 = and i1 %903, %902
  br i1 %904, label %905, label %908
; <label>:905
  %906 = fmul float %266, 0x3FEE6A22A0000000
  %907 = fmul float %266, 0x3FF16CC7C0000000
  br label %1867
; <label>:908
  %909 = call float @dx.op.binary.f32(i32 36, float %894, float %341), !dx.precise !23
  %910 = call float @dx.op.binary.f32(i32 36, float %895, float %341), !dx.precise !23
  %911 = call float @dx.op.binary.f32(i32 36, float %896, float %341), !dx.precise !23
  %912 = call float @dx.op.unary.f32(i32 21, float %909), !dx.precise !23
  %913 = call float @dx.op.unary.f32(i32 21, float %910), !dx.precise !23
  %914 = call float @dx.op.unary.f32(i32 21, float %911), !dx.precise !23
  %915 = fcmp ogt float %894, 0.000000e+00
  %916 = fcmp ogt float %895, 0.000000e+00
  %917 = fcmp ogt float %896, 0.000000e+00
  %918 = or i1 %915, %916
  %919 = or i1 %918, %917
  br i1 %919, label %920, label %1107, !dx.controlflow.hints !27
; <label>:920
  %921 = fadd float %912, -1.000000e+00
  %922 = fadd float %913, -1.000000e+00
  %923 = fadd float %914, -1.000000e+00
  %924 = call float @dx.op.binary.f32(i32 35, float %921, float 0.000000e+00), !dx.precise !23
  %925 = call float @dx.op.binary.f32(i32 35, float %922, float 0.000000e+00), !dx.precise !23
  %926 = call float @dx.op.binary.f32(i32 35, float %923, float 0.000000e+00), !dx.precise !23
  %927 = fcmp ogt float %924, 0.000000e+00
  %928 = fcmp ogt float %925, 0.000000e+00
  %929 = fcmp ogt float %926, 0.000000e+00
  %930 = select i1 %927, float %924, float 1.000000e+00
  %931 = select i1 %928, float %925, float 1.000000e+00
  %932 = select i1 %929, float %926, float 1.000000e+00
  %933 = fmul float %346, %930
  %934 = fmul float %346, %931
  %935 = fmul float %346, %932
  %936 = call float @dx.op.unary.f32(i32 23, float %933), !dx.precise !23
  %937 = call float @dx.op.unary.f32(i32 23, float %934), !dx.precise !23
  %938 = call float @dx.op.unary.f32(i32 23, float %935), !dx.precise !23
  %939 = fmul float %936, 0x3FD73C5A00000000
  %940 = fmul float %937, 0x3FD73C5A00000000
  %941 = fmul float %938, 0x3FD73C5A00000000
  %942 = fadd float %939, 0x3FDE8C0900000000
  %943 = fadd float %940, 0x3FDE8C0900000000
  %944 = fadd float %941, 0x3FDE8C0900000000
  %945 = fsub float -0.000000e+00, %942
  %946 = fsub float -0.000000e+00, %943
  %947 = fsub float -0.000000e+00, %944
  %948 = call float @dx.op.binary.f32(i32 35, float %945, float -8.500000e+00), !dx.precise !23
  %949 = call float @dx.op.binary.f32(i32 35, float %946, float -8.500000e+00), !dx.precise !23
  %950 = call float @dx.op.binary.f32(i32 35, float %947, float -8.500000e+00), !dx.precise !23
  %951 = call float @dx.op.binary.f32(i32 36, float %948, float 8.500000e+00), !dx.precise !23
  %952 = call float @dx.op.binary.f32(i32 36, float %949, float 8.500000e+00), !dx.precise !23
  %953 = call float @dx.op.binary.f32(i32 36, float %950, float 8.500000e+00), !dx.precise !23
  %954 = fmul float %951, %951
  %955 = fmul float %952, %952
  %956 = fmul float %953, %953
  %957 = fmul float %954, 0x3FA2B0B100000000
  %958 = fmul float %955, 0x3FA2B0B100000000
  %959 = fmul float %956, 0x3FA2B0B100000000
  %960 = fadd float %957, 0x3FD97C9BC0000000
  %961 = fadd float %958, 0x3FD97C9BC0000000
  %962 = fadd float %959, 0x3FD97C9BC0000000
  %963 = fmul float %954, %960
  %964 = fmul float %955, %961
  %965 = fmul float %956, %962
  %966 = fadd float %963, 0x3FF20DE0A0000000
  %967 = fadd float %964, 0x3FF20DE0A0000000
  %968 = fadd float %965, 0x3FF20DE0A0000000
  %969 = fmul float %951, %966
  %970 = fmul float %952, %967
  %971 = fmul float %953, %968
  %972 = fmul float %954, 0x3F8158C5A0000000
  %973 = fmul float %955, 0x3F8158C5A0000000
  %974 = fmul float %956, 0x3F8158C5A0000000
  %975 = fadd float %972, 0x3FD0C36120000000
  %976 = fadd float %973, 0x3FD0C36120000000
  %977 = fadd float %974, 0x3FD0C36120000000
  %978 = fmul float %954, %975
  %979 = fmul float %955, %976
  %980 = fmul float %956, %977
  %981 = fadd float %978, 1.000000e+00
  %982 = fadd float %979, 1.000000e+00
  %983 = fadd float %980, 1.000000e+00
  %984 = fdiv float %969, %981
  %985 = fdiv float %970, %982
  %986 = fdiv float %971, %983
  %987 = fmul float %984, -2.000000e+00
  %988 = fmul float %985, -2.000000e+00
  %989 = fmul float %986, -2.000000e+00
  %990 = fmul float %987, 0x3FF7154760000000
  %991 = fmul float %988, 0x3FF7154760000000
  %992 = fmul float %989, 0x3FF7154760000000
  %993 = call float @dx.op.unary.f32(i32 21, float %990), !dx.precise !23
  %994 = call float @dx.op.unary.f32(i32 21, float %991), !dx.precise !23
  %995 = call float @dx.op.unary.f32(i32 21, float %992), !dx.precise !23
  %996 = fadd float %993, 1.000000e+00
  %997 = fadd float %994, 1.000000e+00
  %998 = fadd float %995, 1.000000e+00
  %999 = fdiv float 1.000000e+00, %996
  %1000 = fdiv float 1.000000e+00, %997
  %1001 = fdiv float 1.000000e+00, %998
  %1002 = select i1 %927, float %999, float 1.000000e+00
  %1003 = select i1 %928, float %1000, float 1.000000e+00
  %1004 = select i1 %929, float %1001, float 1.000000e+00
  %1005 = fadd float %939, 0xBFDE8C0900000000
  %1006 = fadd float %940, 0xBFDE8C0900000000
  %1007 = fadd float %941, 0xBFDE8C0900000000
  %1008 = call float @dx.op.binary.f32(i32 35, float %1005, float -8.500000e+00), !dx.precise !23
  %1009 = call float @dx.op.binary.f32(i32 35, float %1006, float -8.500000e+00), !dx.precise !23
  %1010 = call float @dx.op.binary.f32(i32 35, float %1007, float -8.500000e+00), !dx.precise !23
  %1011 = call float @dx.op.binary.f32(i32 36, float %1008, float 8.500000e+00), !dx.precise !23
  %1012 = call float @dx.op.binary.f32(i32 36, float %1009, float 8.500000e+00), !dx.precise !23
  %1013 = call float @dx.op.binary.f32(i32 36, float %1010, float 8.500000e+00), !dx.precise !23
  %1014 = fmul float %1011, %1011
  %1015 = fmul float %1012, %1012
  %1016 = fmul float %1013, %1013
  %1017 = fmul float %1014, 0x3FA2B0B100000000
  %1018 = fmul float %1015, 0x3FA2B0B100000000
  %1019 = fmul float %1016, 0x3FA2B0B100000000
  %1020 = fadd float %1017, 0x3FD97C9BC0000000
  %1021 = fadd float %1018, 0x3FD97C9BC0000000
  %1022 = fadd float %1019, 0x3FD97C9BC0000000
  %1023 = fmul float %1014, %1020
  %1024 = fmul float %1015, %1021
  %1025 = fmul float %1016, %1022
  %1026 = fadd float %1023, 0x3FF20DE0A0000000
  %1027 = fadd float %1024, 0x3FF20DE0A0000000
  %1028 = fadd float %1025, 0x3FF20DE0A0000000
  %1029 = fmul float %1011, %1026
  %1030 = fmul float %1012, %1027
  %1031 = fmul float %1013, %1028
  %1032 = fmul float %1014, 0x3F8158C5A0000000
  %1033 = fmul float %1015, 0x3F8158C5A0000000
  %1034 = fmul float %1016, 0x3F8158C5A0000000
  %1035 = fadd float %1032, 0x3FD0C36120000000
  %1036 = fadd float %1033, 0x3FD0C36120000000
  %1037 = fadd float %1034, 0x3FD0C36120000000
  %1038 = fmul float %1014, %1035
  %1039 = fmul float %1015, %1036
  %1040 = fmul float %1016, %1037
  %1041 = fadd float %1038, 1.000000e+00
  %1042 = fadd float %1039, 1.000000e+00
  %1043 = fadd float %1040, 1.000000e+00
  %1044 = fdiv float %1029, %1041
  %1045 = fdiv float %1030, %1042
  %1046 = fdiv float %1031, %1043
  %1047 = fmul float %1044, -2.000000e+00
  %1048 = fmul float %1045, -2.000000e+00
  %1049 = fmul float %1046, -2.000000e+00
  %1050 = fmul float %1047, 0x3FF7154760000000
  %1051 = fmul float %1048, 0x3FF7154760000000
  %1052 = fmul float %1049, 0x3FF7154760000000
  %1053 = call float @dx.op.unary.f32(i32 21, float %1050), !dx.precise !23
  %1054 = call float @dx.op.unary.f32(i32 21, float %1051), !dx.precise !23
  %1055 = call float @dx.op.unary.f32(i32 21, float %1052), !dx.precise !23
  %1056 = fadd float %1053, 1.000000e+00
  %1057 = fadd float %1054, 1.000000e+00
  %1058 = fadd float %1055, 1.000000e+00
  %1059 = fdiv float 1.000000e+00, %1056
  %1060 = fdiv float 1.000000e+00, %1057
  %1061 = fdiv float 1.000000e+00, %1058
  %1062 = select i1 %927, float %1059, float 0.000000e+00
  %1063 = select i1 %928, float %1060, float 0.000000e+00
  %1064 = select i1 %929, float %1061, float 0.000000e+00
  %1065 = fmul float %438, %924
  %1066 = fmul float %438, %925
  %1067 = fmul float %438, %926
  %1068 = fadd float %1065, 1.000000e+00
  %1069 = fadd float %1066, 1.000000e+00
  %1070 = fadd float %1067, 1.000000e+00
  %1071 = fmul float %924, %1002
  %1072 = fmul float %925, %1003
  %1073 = fmul float %926, %1004
  %1074 = fmul float %345, %1062
  %1075 = fmul float %345, %1063
  %1076 = fmul float %345, %1064
  %1077 = fadd float %1071, %1074
  %1078 = fadd float %1072, %1075
  %1079 = fadd float %1073, %1076
  %1080 = fmul float %431, %1077
  %1081 = fmul float %431, %1078
  %1082 = fmul float %431, %1079
  %1083 = fadd float %1068, %1080
  %1084 = fadd float %1069, %1081
  %1085 = fadd float %1070, %1082
  %1086 = fcmp oge float %894, %341
  %1087 = fcmp oge float %895, %341
  %1088 = fcmp oge float %896, %341
  %1089 = select i1 %1086, float %336, float %1083
  %1090 = select i1 %1087, float %336, float %1084
  %1091 = select i1 %1088, float %336, float %1085
  %1092 = select i1 %915, float %1089, float %912
  %1093 = select i1 %916, float %1090, float %913
  %1094 = select i1 %917, float %1091, float %914
  %1095 = fsub float 1.000000e+00, %1002
  %1096 = fsub float 1.000000e+00, %1003
  %1097 = fsub float 1.000000e+00, %1004
  %1098 = fmul float %431, %1095
  %1099 = fmul float %431, %1096
  %1100 = fmul float %431, %1097
  %1101 = call float @dx.op.unary.f32(i32 7, float %1098), !dx.precise !23
  %1102 = call float @dx.op.unary.f32(i32 7, float %1099), !dx.precise !23
  %1103 = call float @dx.op.unary.f32(i32 7, float %1100), !dx.precise !23
  %1104 = select i1 %915, float %1101, float 0.000000e+00
  %1105 = select i1 %916, float %1102, float 0.000000e+00
  %1106 = select i1 %917, float %1103, float 0.000000e+00
  br label %1107
; <label>:1107
  %1108 = phi float [ %1092, %920 ], [ %912, %908 ]
  %1109 = phi float [ %1093, %920 ], [ %913, %908 ]
  %1110 = phi float [ %1094, %920 ], [ %914, %908 ]
  %1111 = phi float [ %1104, %920 ], [ 0.000000e+00, %908 ]
  %1112 = phi float [ %1105, %920 ], [ 0.000000e+00, %908 ]
  %1113 = phi float [ %1106, %920 ], [ 0.000000e+00, %908 ]
  %1114 = select i1 %552, float %1108, float 0.000000e+00
  %1115 = select i1 %553, float %1109, float 0.000000e+00
  %1116 = select i1 %554, float %1110, float 0.000000e+00
  %1117 = call float @dx.op.dot3.f32(i32 55, float 0x3FDC457920000000, float 0x3FE17FFCE0000000, float 0x3F875198A0000000, float %1114, float %1115, float %1116), !dx.precise !23
  %1118 = fcmp ugt float %1117, 0.000000e+00
  br i1 %1118, label %1119, label %1867
; <label>:1119
  %1120 = fmul float %323, %1117
  %1121 = fcmp ult float %1120, 1.000000e+00
  br i1 %1121, label %1125, label %1122
; <label>:1122
  %1123 = fmul float %266, 0x3FEE6A22A0000000
  %1124 = fmul float %266, 0x3FF16CC7C0000000
  br label %1867
; <label>:1125
  %1126 = call float @dx.op.binary.f32(i32 35, float %1117, float 0x3810000000000000), !dx.precise !23
  %1127 = fdiv float 1.000000e+00, %1126
  %1128 = fmul float %1114, %1127
  %1129 = fmul float %1115, %1127
  %1130 = fmul float %1116, %1127
  %1131 = call float @dx.op.binary.f32(i32 35, float %1128, float 0.000000e+00), !dx.precise !23
  %1132 = call float @dx.op.binary.f32(i32 35, float %1129, float 0.000000e+00), !dx.precise !23
  %1133 = call float @dx.op.binary.f32(i32 35, float %1130, float 0.000000e+00), !dx.precise !23
  %1134 = call float @dx.op.unary.f32(i32 23, float %1131), !dx.precise !23
  %1135 = call float @dx.op.unary.f32(i32 23, float %1132), !dx.precise !23
  %1136 = call float @dx.op.unary.f32(i32 23, float %1133), !dx.precise !23
  %1137 = fmul float %1134, 0x3FD5555560000000
  %1138 = fmul float %1135, 0x3FD5555560000000
  %1139 = fmul float %1136, 0x3FD5555560000000
  %1140 = call float @dx.op.unary.f32(i32 21, float %1137), !dx.precise !23
  %1141 = call float @dx.op.unary.f32(i32 21, float %1138), !dx.precise !23
  %1142 = call float @dx.op.unary.f32(i32 21, float %1139), !dx.precise !23
  %1143 = fcmp ogt float %1114, 0.000000e+00
  %1144 = fcmp ogt float %1115, 0.000000e+00
  %1145 = fcmp ogt float %1116, 0.000000e+00
  %1146 = call float @dx.op.dot3.f32(i32 55, float 0x3FDC457920000000, float 0x3FE17FFCE0000000, float 0x3F875198A0000000, float %1111, float %1112, float %1113), !dx.precise !23
  %1147 = fmul float %288, %1146
  %1148 = fsub float 1.000000e+00, %1147
  %1149 = fmul float %285, %1148
  %1150 = fadd float %1140, -1.000000e+00
  %1151 = select i1 %1143, float %1150, float -1.000000e+00
  %1152 = fadd float %1141, -1.000000e+00
  %1153 = select i1 %1144, float %1152, float -1.000000e+00
  %1154 = fadd float %1142, -1.000000e+00
  %1155 = select i1 %1145, float %1154, float -1.000000e+00
  %1156 = fmul float %1151, %1149
  %1157 = fmul float %1153, %1149
  %1158 = fmul float %1155, %1149
  %1159 = call float @dx.op.unary.f32(i32 6, float %1156), !dx.precise !23
  %1160 = call float @dx.op.unary.f32(i32 6, float %1157), !dx.precise !23
  %1161 = call float @dx.op.unary.f32(i32 6, float %1158), !dx.precise !23
  %1162 = call float @dx.op.binary.f32(i32 35, float %1160, float %1161), !dx.precise !23
  %1163 = call float @dx.op.binary.f32(i32 35, float %1159, float %1162), !dx.precise !23
  %1164 = fcmp ugt float %1163, 0x3E7AD7F2A0000000
  br i1 %1164, label %1169, label %1165
; <label>:1165
  %1166 = fmul float %266, %1120
  %1167 = fmul float %1166, 0x3FEE6A22A0000000
  %1168 = fmul float %1166, 0x3FF16CC7C0000000
  br label %1867
; <label>:1169
  %1170 = fsub float 1.000000e+00, %1120
  %1171 = fdiv float %1120, %1170
  %1172 = call float @dx.op.binary.f32(i32 36, float %1157, float %1158), !dx.precise !23
  %1173 = call float @dx.op.binary.f32(i32 36, float %1156, float %1172), !dx.precise !23
  %1174 = fcmp olt float %1173, 0xBEB0C6F7A0000000
  br i1 %1174, label %1175, label %1178
; <label>:1175
  %1176 = fdiv float -1.000000e+00, %1173
  %1177 = call float @dx.op.binary.f32(i32 36, float 1.600000e+01, float %1176), !dx.precise !23
  br label %1178
; <label>:1178
  %1179 = phi float [ %1177, %1175 ], [ 1.600000e+01, %1169 ]
  %1180 = fmul float %1156, %1156
  %1181 = fmul float %1157, %1157
  %1182 = fmul float %1158, %1158
  %1183 = call float @dx.op.dot3.f32(i32 55, float 0x3FDC457920000000, float 0x3FE17FFCE0000000, float 0x3F875198A0000000, float %1156, float %1157, float %1158), !dx.precise !23
  %1184 = fmul float %1183, 3.000000e+00
  %1185 = call float @dx.op.dot3.f32(i32 55, float 0x3FDC457920000000, float 0x3FE17FFCE0000000, float 0x3F875198A0000000, float %1180, float %1181, float %1182), !dx.precise !23
  %1186 = fmul float %1185, 3.000000e+00
  %1187 = fmul float %489, %1156
  %1188 = call float @dx.op.tertiary.f32(i32 46, float %492, float %1157, float %1187), !dx.precise !23
  %1189 = call float @dx.op.tertiary.f32(i32 46, float %495, float %1158, float %1188), !dx.precise !23
  %1190 = fmul float %498, %1156
  %1191 = call float @dx.op.tertiary.f32(i32 46, float %501, float %1157, float %1190), !dx.precise !23
  %1192 = call float @dx.op.tertiary.f32(i32 46, float %504, float %1158, float %1191), !dx.precise !23
  %1193 = fmul float %507, %1156
  %1194 = call float @dx.op.tertiary.f32(i32 46, float %510, float %1157, float %1193), !dx.precise !23
  %1195 = call float @dx.op.tertiary.f32(i32 46, float %513, float %1158, float %1194), !dx.precise !23
  %1196 = fmul float %1189, 3.000000e+00
  %1197 = fmul float %1192, 3.000000e+00
  %1198 = fmul float %1195, 3.000000e+00
  %1199 = fsub float %1196, %1184
  %1200 = fsub float %1197, %1184
  %1201 = fsub float %1198, %1184
  %1202 = fmul float %489, %1180
  %1203 = call float @dx.op.tertiary.f32(i32 46, float %492, float %1181, float %1202), !dx.precise !23
  %1204 = call float @dx.op.tertiary.f32(i32 46, float %495, float %1182, float %1203), !dx.precise !23
  %1205 = fmul float %498, %1180
  %1206 = call float @dx.op.tertiary.f32(i32 46, float %501, float %1181, float %1205), !dx.precise !23
  %1207 = call float @dx.op.tertiary.f32(i32 46, float %504, float %1182, float %1206), !dx.precise !23
  %1208 = fmul float %507, %1180
  %1209 = call float @dx.op.tertiary.f32(i32 46, float %510, float %1181, float %1208), !dx.precise !23
  %1210 = call float @dx.op.tertiary.f32(i32 46, float %513, float %1182, float %1209), !dx.precise !23
  %1211 = fmul float %1204, 3.000000e+00
  %1212 = fmul float %1207, 3.000000e+00
  %1213 = fmul float %1210, 3.000000e+00
  %1214 = fsub float %1211, %1186
  %1215 = fsub float %1212, %1186
  %1216 = fsub float %1213, %1186
  %1217 = fcmp oge float %1199, 0.000000e+00
  %1218 = fcmp oge float %1200, 0.000000e+00
  %1219 = fcmp oge float %1201, 0.000000e+00
  %1220 = select i1 %1217, float %1171, float -1.000000e+00
  %1221 = select i1 %1218, float %1171, float -1.000000e+00
  %1222 = select i1 %1219, float %1171, float -1.000000e+00
  %1223 = fmul float %1220, %1214
  %1224 = fmul float %1221, %1215
  %1225 = fmul float %1222, %1216
  %1226 = fsub float %1223, %1186
  %1227 = fsub float %1224, %1186
  %1228 = fsub float %1225, %1186
  %1229 = fmul float %1199, %1220
  %1230 = fmul float %1200, %1221
  %1231 = fmul float %1201, %1222
  %1232 = fsub float %1229, %1184
  %1233 = fsub float %1230, %1184
  %1234 = fsub float %1231, %1184
  %1235 = fmul float %1232, %1232
  %1236 = fmul float %1233, %1233
  %1237 = fmul float %1234, %1234
  %1238 = fmul float %1226, 4.000000e+00
  %1239 = fmul float %1227, 4.000000e+00
  %1240 = fmul float %1228, 4.000000e+00
  %1241 = fadd float %1235, %1238
  %1242 = fadd float %1236, %1239
  %1243 = fadd float %1237, %1240
  %1244 = call float @dx.op.binary.f32(i32 35, float %1241, float 0.000000e+00), !dx.precise !23
  %1245 = call float @dx.op.binary.f32(i32 35, float %1242, float 0.000000e+00), !dx.precise !23
  %1246 = call float @dx.op.binary.f32(i32 35, float %1243, float 0.000000e+00), !dx.precise !23
  %1247 = call float @dx.op.unary.f32(i32 24, float %1244), !dx.precise !23
  %1248 = call float @dx.op.unary.f32(i32 24, float %1245), !dx.precise !23
  %1249 = call float @dx.op.unary.f32(i32 24, float %1246), !dx.precise !23
  %1250 = fadd float %1232, %1247
  %1251 = fadd float %1233, %1248
  %1252 = fadd float %1234, %1249
  %1253 = fdiv float 2.000000e+00, %1250
  %1254 = fdiv float 2.000000e+00, %1251
  %1255 = fdiv float 2.000000e+00, %1252
  %1256 = fcmp ogt float %1250, 0x3D71979980000000
  %1257 = fcmp ogt float %1251, 0x3D71979980000000
  %1258 = fcmp ogt float %1252, 0x3D71979980000000
  %1259 = select i1 %1256, float %1253, float %1179
  %1260 = select i1 %1257, float %1254, float %1179
  %1261 = select i1 %1258, float %1255, float %1179
  %1262 = call float @dx.op.binary.f32(i32 36, float %1260, float %1261), !dx.precise !23
  %1263 = call float @dx.op.binary.f32(i32 36, float %1259, float %1262), !dx.precise !23
  %1264 = call float @dx.op.binary.f32(i32 35, float %1263, float 0x3EB0C6F7A0000000), !dx.precise !23
  %1265 = call float @dx.op.binary.f32(i32 36, float %1264, float %1179), !dx.precise !23
  %1266 = fcmp olt float %1265, 3.000000e+00
  br i1 %1266, label %1267, label %1513, !dx.controlflow.hints !28
; <label>:1267
  %1268 = fmul float %1156, %1180
  %1269 = fmul float %1157, %1181
  %1270 = fmul float %1158, %1182
  %1271 = call float @dx.op.dot3.f32(i32 55, float 0x3FDC457920000000, float 0x3FE17FFCE0000000, float 0x3F875198A0000000, float %1268, float %1269, float %1270), !dx.precise !23
  %1272 = fmul float %489, %1268
  %1273 = call float @dx.op.tertiary.f32(i32 46, float %492, float %1269, float %1272), !dx.precise !23
  %1274 = call float @dx.op.tertiary.f32(i32 46, float %495, float %1270, float %1273), !dx.precise !23
  %1275 = fmul float %498, %1268
  %1276 = call float @dx.op.tertiary.f32(i32 46, float %501, float %1269, float %1275), !dx.precise !23
  %1277 = call float @dx.op.tertiary.f32(i32 46, float %504, float %1270, float %1276), !dx.precise !23
  %1278 = fmul float %507, %1268
  %1279 = call float @dx.op.tertiary.f32(i32 46, float %510, float %1269, float %1278), !dx.precise !23
  %1280 = call float @dx.op.tertiary.f32(i32 46, float %513, float %1270, float %1279), !dx.precise !23
  %1281 = fsub float %1274, %1271
  %1282 = fsub float %1277, %1271
  %1283 = fsub float %1280, %1271
  br label %1284
; <label>:1284
  %1285 = phi float [ %1265, %1267 ], [ %1451, %1445 ]
  %1286 = phi float [ 0.000000e+00, %1267 ], [ %1447, %1445 ]
  %1287 = phi float [ %1179, %1267 ], [ %1448, %1445 ]
  %1288 = phi i32 [ 0, %1267 ], [ %1449, %1445 ]
  %1289 = phi i32 [ 0, %1267 ], [ %1452, %1445 ]
  %1290 = fmul float %1281, %1285
  %1291 = fmul float %1282, %1285
  %1292 = fmul float %1283, %1285
  %1293 = fadd float %1214, %1290
  %1294 = fadd float %1215, %1291
  %1295 = fadd float %1216, %1292
  %1296 = fmul float %1285, %1293
  %1297 = fmul float %1285, %1294
  %1298 = fmul float %1285, %1295
  %1299 = fadd float %1199, %1296
  %1300 = fadd float %1200, %1297
  %1301 = fadd float %1201, %1298
  %1302 = fmul float %1285, %1299
  %1303 = fmul float %1285, %1300
  %1304 = fmul float %1285, %1301
  %1305 = fmul float %1281, 3.000000e+00
  %1306 = fmul float %1282, 3.000000e+00
  %1307 = fmul float %1283, 3.000000e+00
  %1308 = fmul float %1305, %1285
  %1309 = fmul float %1306, %1285
  %1310 = fmul float %1307, %1285
  %1311 = fmul float %1214, 2.000000e+00
  %1312 = fmul float %1215, 2.000000e+00
  %1313 = fmul float %1216, 2.000000e+00
  %1314 = fadd float %1311, %1308
  %1315 = fadd float %1312, %1309
  %1316 = fadd float %1313, %1310
  %1317 = fmul float %1285, %1314
  %1318 = fmul float %1285, %1315
  %1319 = fmul float %1285, %1316
  %1320 = fadd float %1199, %1317
  %1321 = fadd float %1200, %1318
  %1322 = fadd float %1201, %1319
  %1323 = fmul float %1271, %1285
  %1324 = fadd float %1186, %1323
  %1325 = fmul float %1285, %1324
  %1326 = fadd float %1184, %1325
  %1327 = fmul float %1285, %1326
  %1328 = fadd float %1327, 1.000000e+00
  %1329 = fmul float %1271, 3.000000e+00
  %1330 = fmul float %1329, %1285
  %1331 = fmul float %1186, 2.000000e+00
  %1332 = fadd float %1331, %1330
  %1333 = fmul float %1285, %1332
  %1334 = fadd float %1184, %1333
  %1335 = fdiv float 1.000000e+00, %1328
  %1336 = fcmp oge float %1302, 0.000000e+00
  %1337 = fcmp oge float %1303, 0.000000e+00
  %1338 = fcmp oge float %1304, 0.000000e+00
  %1339 = select i1 %1336, float %1171, float -1.000000e+00
  %1340 = select i1 %1337, float %1171, float -1.000000e+00
  %1341 = select i1 %1338, float %1171, float -1.000000e+00
  %1342 = fmul float %1302, %1339
  %1343 = fmul float %1303, %1340
  %1344 = fmul float %1304, %1341
  %1345 = call float @dx.op.binary.f32(i32 35, float %1342, float 0.000000e+00), !dx.precise !23
  %1346 = call float @dx.op.binary.f32(i32 35, float %1343, float 0.000000e+00), !dx.precise !23
  %1347 = call float @dx.op.binary.f32(i32 35, float %1344, float 0.000000e+00), !dx.precise !23
  %1348 = call float @dx.op.binary.f32(i32 35, float %1346, float %1347), !dx.precise !23
  %1349 = call float @dx.op.binary.f32(i32 35, float %1345, float %1348), !dx.precise !23
  %1350 = call float @dx.op.binary.f32(i32 35, float %1349, float 0x3D71979980000000), !dx.precise !23
  %1351 = fdiv float %1345, %1350
  %1352 = fdiv float %1346, %1350
  %1353 = fdiv float %1347, %1350
  %1354 = fmul float %1351, %1351
  %1355 = fmul float %1352, %1352
  %1356 = fmul float %1353, %1353
  %1357 = fmul float %1354, %1354
  %1358 = fmul float %1355, %1355
  %1359 = fmul float %1356, %1356
  %1360 = fmul float %1357, %1357
  %1361 = fmul float %1358, %1358
  %1362 = fmul float %1359, %1359
  %1363 = fmul float %1360, %1360
  %1364 = fmul float %1361, %1361
  %1365 = fmul float %1362, %1362
  %1366 = call float @dx.op.dot3.f32(i32 55, float %1363, float %1364, float %1365, float %1363, float %1364, float %1365), !dx.precise !23
  %1367 = call float @dx.op.binary.f32(i32 35, float %1366, float 0x3810000000000000), !dx.precise !23
  %1368 = call float @dx.op.unary.f32(i32 23, float %1367), !dx.precise !23
  %1369 = fmul float %1368, 3.125000e-02
  %1370 = call float @dx.op.unary.f32(i32 21, float %1369), !dx.precise !23
  %1371 = fmul float %1335, %1350
  %1372 = fmul float %1371, %1370
  %1373 = fmul float %1334, %1335
  %1374 = fmul float %1302, %1373
  %1375 = fmul float %1303, %1373
  %1376 = fmul float %1304, %1373
  %1377 = fsub float %1320, %1374
  %1378 = fsub float %1321, %1375
  %1379 = fsub float %1322, %1376
  %1380 = fmul float %1339, %1377
  %1381 = fmul float %1340, %1378
  %1382 = fmul float %1341, %1379
  %1383 = fmul float %1360, %1363
  %1384 = fmul float %1361, %1364
  %1385 = fmul float %1362, %1365
  %1386 = fmul float %1354, %1357
  %1387 = fmul float %1355, %1358
  %1388 = fmul float %1356, %1359
  %1389 = fmul float %1351, %1386
  %1390 = fmul float %1352, %1387
  %1391 = fmul float %1353, %1388
  %1392 = fmul float %1389, %1383
  %1393 = fmul float %1390, %1384
  %1394 = fmul float %1391, %1385
  %1395 = call float @dx.op.dot3.f32(i32 55, float %1392, float %1393, float %1394, float %1380, float %1381, float %1382), !dx.precise !23
  %1396 = fmul float %1335, %1370
  %1397 = fdiv float %1396, %1367
  %1398 = fmul float %1395, %1397
  %1399 = fadd float %1372, -1.000000e+00
  %1400 = call float @dx.op.unary.f32(i32 6, float %1399), !dx.precise !23
  %1401 = fcmp ugt float %1400, 0x3EE4F8B580000000
  br i1 %1401, label %1402, label %1454
; <label>:1402
  %1403 = fcmp oge float %1285, %1179
  %1404 = fcmp olt float %1372, 1.000000e+00
  %1405 = and i1 %1403, %1404
  br i1 %1405, label %1454, label %1406
; <label>:1406
  %1407 = call float @dx.op.unary.f32(i32 24, float %1372), !dx.precise !23
  %1408 = fsub float %1372, %1407
  %1409 = fmul float %1408, 2.000000e+00
  %1410 = call float @dx.op.binary.f32(i32 35, float %1398, float 0x3D71979980000000), !dx.precise !23
  %1411 = fdiv float %1409, %1410
  %1412 = fsub float %1285, %1411
  %1413 = fcmp ogt float %1398, 0x3EB0C6F7A0000000
  br i1 %1404, label %1414, label %1436
; <label>:1414
  %1415 = call float @dx.op.binary.f32(i32 35, float %1286, float %1285), !dx.precise !23
  %1416 = icmp eq i32 %1288, 0
  br i1 %1413, label %1417, label %1429
; <label>:1417
  br i1 %1416, label %1425, label %1418
; <label>:1418
  %1419 = fcmp oge float %1412, %1415
  %1420 = fcmp ole float %1412, %1287
  %1421 = and i1 %1420, %1419
  br i1 %1421, label %1445, label %1422
; <label>:1422
  %1423 = fadd float %1287, %1415
  %1424 = fmul float %1423, 5.000000e-01
  br label %1445
; <label>:1425
  %1426 = fmul float %1285, 2.000000e+00
  %1427 = call float @dx.op.binary.f32(i32 36, float %1426, float %1179), !dx.precise !23
  %1428 = call float @dx.op.binary.f32(i32 36, float %1412, float %1427), !dx.precise !23
  br label %1445
; <label>:1429
  br i1 %1416, label %1433, label %1430
; <label>:1430
  %1431 = fadd float %1287, %1415
  %1432 = fmul float %1431, 5.000000e-01
  br label %1445
; <label>:1433
  %1434 = fmul float %1285, 1.500000e+00
  %1435 = call float @dx.op.binary.f32(i32 36, float %1434, float %1179), !dx.precise !23
  br label %1445
; <label>:1436
  %1437 = call float @dx.op.binary.f32(i32 36, float %1287, float %1285), !dx.precise !23
  %1438 = fcmp oge float %1412, %1286
  %1439 = and i1 %1413, %1438
  %1440 = fcmp ole float %1412, %1437
  %1441 = and i1 %1439, %1440
  %1442 = fadd float %1286, %1437
  %1443 = fmul float %1442, 5.000000e-01
  %1444 = select i1 %1441, float %1412, float %1443
  br label %1445
; <label>:1445
  %1446 = phi float [ %1428, %1425 ], [ %1424, %1422 ], [ %1412, %1418 ], [ %1432, %1430 ], [ %1435, %1433 ], [ %1444, %1436 ]
  %1447 = phi float [ %1415, %1425 ], [ %1415, %1422 ], [ %1415, %1418 ], [ %1415, %1430 ], [ %1415, %1433 ], [ %1286, %1436 ]
  %1448 = phi float [ %1287, %1425 ], [ %1287, %1422 ], [ %1287, %1418 ], [ %1287, %1430 ], [ %1287, %1433 ], [ %1437, %1436 ]
  %1449 = phi i32 [ 0, %1425 ], [ %1288, %1422 ], [ %1288, %1418 ], [ %1288, %1430 ], [ 0, %1433 ], [ 1, %1436 ]
  %1450 = call float @dx.op.binary.f32(i32 35, float %1446, float 0x3EB0C6F7A0000000), !dx.precise !23
  %1451 = call float @dx.op.binary.f32(i32 36, float %1450, float %1179), !dx.precise !23
  %1452 = add nuw nsw i32 %1289, 1
  %1453 = icmp slt i32 %1452, 3
  br i1 %1453, label %1284, label %1454, !llvm.loop !29
; <label>:1454
  %1455 = phi float [ %1285, %1402 ], [ %1285, %1284 ], [ %1451, %1445 ]
  %1456 = fcmp ult float %1455, 0x3F947AE140000000
  br i1 %1456, label %1477, label %1457
; <label>:1457
  %1458 = call float @dx.op.binary.f32(i32 35, float %1455, float 1.000000e+00), !dx.precise !23
  %1459 = fdiv float 1.000000e+00, %1458
  %1460 = fmul float %1455, %1459
  %1461 = fmul float %1459, %1459
  %1462 = fmul float %1460, %1460
  %1463 = fmul float %1461, %1461
  %1464 = fmul float %1462, %1462
  %1465 = fmul float %1463, %1463
  %1466 = fmul float %1464, %1464
  %1467 = fmul float %1466, 5.000000e-01
  %1468 = fmul float %1466, %1467
  %1469 = fmul float %1465, %1466
  %1470 = fadd float %1469, %1468
  %1471 = fmul float %1465, %1465
  %1472 = fadd float %1471, %1470
  %1473 = fdiv float %1470, %1472
  %1474 = call float @dx.op.unary.f32(i32 24, float %1473), !dx.precise !23
  %1475 = call float @dx.op.unary.f32(i32 24, float %1474), !dx.precise !23
  %1476 = call float @dx.op.unary.f32(i32 24, float %1475), !dx.precise !23
  br label %1477
; <label>:1477
  %1478 = phi float [ %1476, %1457 ], [ %1455, %1454 ]
  %1479 = fadd float %1478, -1.000000e+00
  %1480 = fadd float %1479, 1.000000e+00
  %1481 = fmul float %1271, %1480
  %1482 = fadd float %1186, %1481
  %1483 = fmul float %1480, %1482
  %1484 = fadd float %1184, %1483
  %1485 = fmul float %1480, %1484
  %1486 = fadd float %1485, 1.000000e+00
  %1487 = fdiv float 1.000000e+00, %1486
  %1488 = fmul float %1281, %1480
  %1489 = fmul float %1282, %1480
  %1490 = fmul float %1283, %1480
  %1491 = fadd float %1214, %1488
  %1492 = fadd float %1215, %1489
  %1493 = fadd float %1216, %1490
  %1494 = fmul float %1480, %1491
  %1495 = fmul float %1480, %1492
  %1496 = fmul float %1480, %1493
  %1497 = fadd float %1199, %1494
  %1498 = fadd float %1200, %1495
  %1499 = fadd float %1201, %1496
  %1500 = fmul float %1480, %1497
  %1501 = fmul float %1480, %1498
  %1502 = fmul float %1480, %1499
  %1503 = fmul float %266, %1120
  %1504 = fmul float %1487, %1500
  %1505 = fmul float %1487, %1501
  %1506 = fmul float %1487, %1502
  %1507 = fadd float %1504, 1.000000e+00
  %1508 = fadd float %1505, 1.000000e+00
  %1509 = fadd float %1506, 1.000000e+00
  %1510 = fmul float %1503, %1507
  %1511 = fmul float %1503, %1508
  %1512 = fmul float %1503, %1509
  br label %1513
; <label>:1513
  %1514 = phi float [ %1510, %1477 ], [ 0.000000e+00, %1178 ]
  %1515 = phi float [ %1511, %1477 ], [ 0.000000e+00, %1178 ]
  %1516 = phi float [ %1512, %1477 ], [ 0.000000e+00, %1178 ]
  %1517 = phi float [ %1480, %1477 ], [ 1.000000e+00, %1178 ]
  %1518 = phi float [ %1487, %1477 ], [ 1.000000e+00, %1178 ]
  %1519 = phi i1 [ true, %1477 ], [ false, %1178 ]
  br i1 %1519, label %1552, label %1520
; <label>:1520
  %1521 = fmul float %1156, %1517
  %1522 = fmul float %1157, %1517
  %1523 = fmul float %1158, %1517
  %1524 = fadd float %1521, 1.000000e+00
  %1525 = fadd float %1522, 1.000000e+00
  %1526 = fadd float %1523, 1.000000e+00
  %1527 = call float @dx.op.binary.f32(i32 35, float %1524, float 0.000000e+00), !dx.precise !23
  %1528 = call float @dx.op.binary.f32(i32 35, float %1525, float 0.000000e+00), !dx.precise !23
  %1529 = call float @dx.op.binary.f32(i32 35, float %1526, float 0.000000e+00), !dx.precise !23
  %1530 = fmul float %1527, %1527
  %1531 = fmul float %1528, %1528
  %1532 = fmul float %1529, %1529
  %1533 = fmul float %1527, %1530
  %1534 = fmul float %1528, %1531
  %1535 = fmul float %1529, %1532
  %1536 = call float @dx.op.dot3.f32(i32 55, float 0x3FDC457920000000, float 0x3FE17FFCE0000000, float 0x3F875198A0000000, float %1533, float %1534, float %1535), !dx.precise !23
  %1537 = fdiv float 1.000000e+00, %1536
  %1538 = fmul float %266, %1120
  %1539 = fmul float %1538, %1537
  %1540 = fmul float %489, %1533
  %1541 = call float @dx.op.tertiary.f32(i32 46, float %492, float %1534, float %1540), !dx.precise !23
  %1542 = call float @dx.op.tertiary.f32(i32 46, float %495, float %1535, float %1541), !dx.precise !23
  %1543 = fmul float %498, %1533
  %1544 = call float @dx.op.tertiary.f32(i32 46, float %501, float %1534, float %1543), !dx.precise !23
  %1545 = call float @dx.op.tertiary.f32(i32 46, float %504, float %1535, float %1544), !dx.precise !23
  %1546 = fmul float %507, %1533
  %1547 = call float @dx.op.tertiary.f32(i32 46, float %510, float %1534, float %1546), !dx.precise !23
  %1548 = call float @dx.op.tertiary.f32(i32 46, float %513, float %1535, float %1547), !dx.precise !23
  %1549 = fmul float %1539, %1542
  %1550 = fmul float %1539, %1545
  %1551 = fmul float %1539, %1548
  br label %1552
; <label>:1552
  %1553 = phi float [ %1514, %1513 ], [ %1549, %1520 ]
  %1554 = phi float [ %1515, %1513 ], [ %1550, %1520 ]
  %1555 = phi float [ %1516, %1513 ], [ %1551, %1520 ]
  %1556 = phi float [ %1518, %1513 ], [ %1537, %1520 ]
  %1557 = fcmp olt float %1517, 0x3FEFFBE760000000
  br i1 %1557, label %1558, label %1848
; <label>:1558
  %1559 = call float @dx.op.binary.f32(i32 35, float %1554, float %1555), !dx.precise !23
  %1560 = call float @dx.op.binary.f32(i32 35, float %1553, float %1559), !dx.precise !23
  %1561 = fmul float %266, 0x3FEFFF2E40000000
  %1562 = fcmp olt float %1560, %1561
  br i1 %1562, label %1563, label %1848, !dx.controlflow.hints !31
; <label>:1563
  %1564 = fmul float %263, %1117
  %1565 = call float @dx.op.binary.f32(i32 35, float %1564, float 0x3F1A36E2E0000000), !dx.precise !23
  %1566 = fmul float %1156, %1517
  %1567 = fmul float %1157, %1517
  %1568 = fmul float %1158, %1517
  %1569 = fadd float %1566, 1.000000e+00
  %1570 = fadd float %1567, 1.000000e+00
  %1571 = fadd float %1568, 1.000000e+00
  %1572 = call float @dx.op.binary.f32(i32 35, float %1569, float 0.000000e+00), !dx.precise !23
  %1573 = call float @dx.op.binary.f32(i32 35, float %1570, float 0.000000e+00), !dx.precise !23
  %1574 = call float @dx.op.binary.f32(i32 35, float %1571, float 0.000000e+00), !dx.precise !23
  %1575 = fadd float %1156, 1.000000e+00
  %1576 = fadd float %1157, 1.000000e+00
  %1577 = fadd float %1158, 1.000000e+00
  %1578 = call float @dx.op.binary.f32(i32 35, float %1575, float 0.000000e+00), !dx.precise !23
  %1579 = call float @dx.op.binary.f32(i32 35, float %1576, float 0.000000e+00), !dx.precise !23
  %1580 = call float @dx.op.binary.f32(i32 35, float %1577, float 0.000000e+00), !dx.precise !23
  %1581 = fmul float %1578, %1578
  %1582 = fmul float %1579, %1579
  %1583 = fmul float %1580, %1580
  %1584 = fmul float %1578, %1581
  %1585 = fmul float %1579, %1582
  %1586 = fmul float %1580, %1583
  %1587 = call float @dx.op.dot3.f32(i32 55, float 0x3FDC457920000000, float 0x3FE17FFCE0000000, float 0x3F875198A0000000, float %1584, float %1585, float %1586), !dx.precise !23
  %1588 = call float @dx.op.binary.f32(i32 35, float %1587, float 0x3D71979980000000), !dx.precise !23
  %1589 = fdiv float %1584, %1588
  %1590 = fdiv float %1585, %1588
  %1591 = fdiv float %1586, %1588
  %1592 = fmul float %1572, %1572
  %1593 = fmul float %1573, %1573
  %1594 = fmul float %1574, %1574
  %1595 = fmul float %1572, %1592
  %1596 = fmul float %1573, %1593
  %1597 = fmul float %1574, %1594
  %1598 = fmul float %1556, %1595
  %1599 = fmul float %1556, %1596
  %1600 = fmul float %1556, %1597
  %1601 = fmul float %1565, 0x3FDDB4C860000000
  %1602 = fmul float %1601, %1589
  %1603 = fmul float %1601, %1590
  %1604 = fmul float %1601, %1591
  %1605 = call float @dx.op.binary.f32(i32 35, float %1602, float 0.000000e+00), !dx.precise !23
  %1606 = call float @dx.op.binary.f32(i32 35, float %1603, float 0.000000e+00), !dx.precise !23
  %1607 = call float @dx.op.binary.f32(i32 35, float %1604, float 0.000000e+00), !dx.precise !23
  %1608 = call float @dx.op.unary.f32(i32 23, float %1605), !dx.precise !23
  %1609 = call float @dx.op.unary.f32(i32 23, float %1606), !dx.precise !23
  %1610 = call float @dx.op.unary.f32(i32 23, float %1607), !dx.precise !23
  %1611 = fmul float %1608, 0x3FDAE147A0000000
  %1612 = fmul float %1609, 0x3FDAE147A0000000
  %1613 = fmul float %1610, 0x3FDAE147A0000000
  %1614 = call float @dx.op.unary.f32(i32 21, float %1611), !dx.precise !23
  %1615 = call float @dx.op.unary.f32(i32 21, float %1612), !dx.precise !23
  %1616 = call float @dx.op.unary.f32(i32 21, float %1613), !dx.precise !23
  %1617 = fmul float %1614, 4.000000e+02
  %1618 = fmul float %1615, 4.000000e+02
  %1619 = fmul float %1616, 4.000000e+02
  %1620 = fadd float %1614, 0x403B2147A0000000
  %1621 = fadd float %1615, 0x403B2147A0000000
  %1622 = fadd float %1616, 0x403B2147A0000000
  %1623 = fdiv float %1617, %1620
  %1624 = fdiv float %1618, %1621
  %1625 = fdiv float %1619, %1622
  %1626 = fadd float %1623, 0x3FB99999A0000000
  %1627 = fadd float %1624, 0x3FB99999A0000000
  %1628 = fadd float %1625, 0x3FB99999A0000000
  %1629 = fmul float %1627, 0x3FF1745D20000000
  %1630 = fsub float %1626, %1629
  %1631 = fmul float %1628, 0x3FB745D180000000
  %1632 = fadd float %1630, %1631
  %1633 = fadd float %1626, %1627
  %1634 = fmul float %1628, 2.000000e+00
  %1635 = fsub float %1633, %1634
  %1636 = fmul float %1635, 0x3FBC71C720000000
  %1637 = fmul float %1632, %1632
  %1638 = fmul float %1636, %1636
  %1639 = fadd float %1637, %1638
  %1640 = fmul float %1626, 2.000000e+00
  %1641 = fadd float %1640, %1627
  %1642 = fmul float %1628, 0x3FA99999A0000000
  %1643 = fadd float %1641, %1642
  %1644 = fadd float %1643, 0xBFD3851EC0000000
  %1645 = fmul float %1644, 0x3FF0013EC0000000
  %1646 = call float @dx.op.binary.f32(i32 35, float %1645, float 0x3EB0C6F7A0000000), !dx.precise !23
  %1647 = fmul float %1646, 0x3FA021A440000000
  %1648 = call float @dx.op.unary.f32(i32 23, float %1647), !dx.precise !23
  %1649 = fmul float %1648, 0x3FF23161A0000000
  %1650 = call float @dx.op.unary.f32(i32 21, float %1649), !dx.precise !23
  %1651 = fmul float %1650, 1.000000e+02
  %1652 = fcmp ogt float %1639, 0x3AF357C2A0000000
  br i1 %1652, label %1653, label %1703
; <label>:1653
  %1654 = call float @dx.op.unary.f32(i32 25, float %1639), !dx.precise !23
  %1655 = fmul float %1639, %1654
  %1656 = fmul float %1632, %1654
  %1657 = fmul float %1636, %1654
  %1658 = fmul float %1656, 2.000000e+00
  %1659 = fmul float %1656, %1658
  %1660 = fadd float %1659, -1.000000e+00
  %1661 = fmul float %1657, 2.000000e+00
  %1662 = fmul float %1656, %1661
  %1663 = fmul float %1660, 2.000000e+00
  %1664 = fadd float %1663, -1.000000e+00
  %1665 = fmul float %1656, %1664
  %1666 = fadd float %1663, 1.000000e+00
  %1667 = fmul float %1657, %1666
  %1668 = fmul float %1660, %1663
  %1669 = fadd float %1668, -1.000000e+00
  %1670 = fmul float %1662, 2.000000e+00
  %1671 = fmul float %1670, %1660
  %1672 = fmul float %1656, 0x3FC47AE140000000
  %1673 = fsub float 0x3FE9581060000000, %1672
  %1674 = fmul float %1660, 0x3FC0E56040000000
  %1675 = fadd float %1673, %1674
  %1676 = fmul float %1657, 0x3FD9EB8520000000
  %1677 = fsub float %1675, %1676
  %1678 = fmul float %1662, 0x3FB47AE140000000
  %1679 = fadd float %1678, %1677
  %1680 = fmul float %1656, 0x3FADCC6400000000
  %1681 = fsub float 1.000000e+00, %1680
  %1682 = fmul float %1660, 0x3F9A6B50C0000000
  %1683 = fsub float %1681, %1682
  %1684 = fmul float %1665, 0x3FC13DD980000000
  %1685 = fsub float %1683, %1684
  %1686 = fmul float %1669, 0x3F9D97F620000000
  %1687 = fadd float %1686, %1685
  %1688 = fmul float %1657, 0x3FC2E147A0000000
  %1689 = fsub float %1687, %1688
  %1690 = fmul float %1662, 0x3F9F8A0900000000
  %1691 = fsub float %1689, %1690
  %1692 = fmul float %1667, 0x3FA3B645A0000000
  %1693 = fadd float %1692, %1691
  %1694 = fmul float %1671, 0x3F83A92A40000000
  %1695 = fadd float %1694, %1693
  %1696 = fmul float %1695, 0x4045567FE0000000
  %1697 = fmul float %1655, %1696
  %1698 = call float @dx.op.binary.f32(i32 35, float %1697, float 0.000000e+00), !dx.precise !23
  %1699 = call float @dx.op.unary.f32(i32 23, float %1698), !dx.precise !23
  %1700 = fmul float %1699, 0x3FE2C8B440000000
  %1701 = call float @dx.op.unary.f32(i32 21, float %1700), !dx.precise !23
  %1702 = fmul float %1701, %1679
  br label %1703
; <label>:1703
  %1704 = phi float [ %1702, %1653 ], [ 0.000000e+00, %1563 ]
  %1705 = fadd float %1651, %1704
  %1706 = fmul float %1601, %1598
  %1707 = fmul float %1601, %1599
  %1708 = fmul float %1601, %1600
  %1709 = call float @dx.op.binary.f32(i32 35, float %1706, float 0.000000e+00), !dx.precise !23
  %1710 = call float @dx.op.binary.f32(i32 35, float %1707, float 0.000000e+00), !dx.precise !23
  %1711 = call float @dx.op.binary.f32(i32 35, float %1708, float 0.000000e+00), !dx.precise !23
  %1712 = call float @dx.op.unary.f32(i32 23, float %1709), !dx.precise !23
  %1713 = call float @dx.op.unary.f32(i32 23, float %1710), !dx.precise !23
  %1714 = call float @dx.op.unary.f32(i32 23, float %1711), !dx.precise !23
  %1715 = fmul float %1712, 0x3FDAE147A0000000
  %1716 = fmul float %1713, 0x3FDAE147A0000000
  %1717 = fmul float %1714, 0x3FDAE147A0000000
  %1718 = call float @dx.op.unary.f32(i32 21, float %1715), !dx.precise !23
  %1719 = call float @dx.op.unary.f32(i32 21, float %1716), !dx.precise !23
  %1720 = call float @dx.op.unary.f32(i32 21, float %1717), !dx.precise !23
  %1721 = fmul float %1718, 4.000000e+02
  %1722 = fmul float %1719, 4.000000e+02
  %1723 = fmul float %1720, 4.000000e+02
  %1724 = fadd float %1718, 0x403B2147A0000000
  %1725 = fadd float %1719, 0x403B2147A0000000
  %1726 = fadd float %1720, 0x403B2147A0000000
  %1727 = fdiv float %1721, %1724
  %1728 = fdiv float %1722, %1725
  %1729 = fdiv float %1723, %1726
  %1730 = fadd float %1727, 0x3FB99999A0000000
  %1731 = fadd float %1728, 0x3FB99999A0000000
  %1732 = fadd float %1729, 0x3FB99999A0000000
  %1733 = fmul float %1731, 0x3FF1745D20000000
  %1734 = fsub float %1730, %1733
  %1735 = fmul float %1732, 0x3FB745D180000000
  %1736 = fadd float %1734, %1735
  %1737 = fadd float %1730, %1731
  %1738 = fmul float %1732, 2.000000e+00
  %1739 = fsub float %1737, %1738
  %1740 = fmul float %1739, 0x3FBC71C720000000
  %1741 = fmul float %1736, %1736
  %1742 = fmul float %1740, %1740
  %1743 = fadd float %1741, %1742
  %1744 = fmul float %1730, 2.000000e+00
  %1745 = fadd float %1744, %1731
  %1746 = fmul float %1732, 0x3FA99999A0000000
  %1747 = fadd float %1745, %1746
  %1748 = fadd float %1747, 0xBFD3851EC0000000
  %1749 = fmul float %1748, 0x3FF0013EC0000000
  %1750 = call float @dx.op.binary.f32(i32 35, float %1749, float 0x3EB0C6F7A0000000), !dx.precise !23
  %1751 = fmul float %1750, 0x3FA021A440000000
  %1752 = call float @dx.op.unary.f32(i32 23, float %1751), !dx.precise !23
  %1753 = fmul float %1752, 0x3FF23161A0000000
  %1754 = call float @dx.op.unary.f32(i32 21, float %1753), !dx.precise !23
  %1755 = fmul float %1754, 1.000000e+02
  %1756 = fcmp ogt float %1743, 0x3AF357C2A0000000
  br i1 %1756, label %1757, label %1807
; <label>:1757
  %1758 = call float @dx.op.unary.f32(i32 25, float %1743), !dx.precise !23
  %1759 = fmul float %1743, %1758
  %1760 = fmul float %1736, %1758
  %1761 = fmul float %1740, %1758
  %1762 = fmul float %1760, 2.000000e+00
  %1763 = fmul float %1760, %1762
  %1764 = fadd float %1763, -1.000000e+00
  %1765 = fmul float %1761, 2.000000e+00
  %1766 = fmul float %1760, %1765
  %1767 = fmul float %1764, 2.000000e+00
  %1768 = fadd float %1767, -1.000000e+00
  %1769 = fmul float %1760, %1768
  %1770 = fadd float %1767, 1.000000e+00
  %1771 = fmul float %1761, %1770
  %1772 = fmul float %1764, %1767
  %1773 = fadd float %1772, -1.000000e+00
  %1774 = fmul float %1766, 2.000000e+00
  %1775 = fmul float %1774, %1764
  %1776 = fmul float %1760, 0x3FC47AE140000000
  %1777 = fsub float 0x3FE9581060000000, %1776
  %1778 = fmul float %1764, 0x3FC0E56040000000
  %1779 = fadd float %1777, %1778
  %1780 = fmul float %1761, 0x3FD9EB8520000000
  %1781 = fsub float %1779, %1780
  %1782 = fmul float %1766, 0x3FB47AE140000000
  %1783 = fadd float %1782, %1781
  %1784 = fmul float %1760, 0x3FADCC6400000000
  %1785 = fsub float 1.000000e+00, %1784
  %1786 = fmul float %1764, 0x3F9A6B50C0000000
  %1787 = fsub float %1785, %1786
  %1788 = fmul float %1769, 0x3FC13DD980000000
  %1789 = fsub float %1787, %1788
  %1790 = fmul float %1773, 0x3F9D97F620000000
  %1791 = fadd float %1790, %1789
  %1792 = fmul float %1761, 0x3FC2E147A0000000
  %1793 = fsub float %1791, %1792
  %1794 = fmul float %1766, 0x3F9F8A0900000000
  %1795 = fsub float %1793, %1794
  %1796 = fmul float %1771, 0x3FA3B645A0000000
  %1797 = fadd float %1796, %1795
  %1798 = fmul float %1775, 0x3F83A92A40000000
  %1799 = fadd float %1798, %1797
  %1800 = fmul float %1799, 0x4045567FE0000000
  %1801 = fmul float %1759, %1800
  %1802 = call float @dx.op.binary.f32(i32 35, float %1801, float 0.000000e+00), !dx.precise !23
  %1803 = call float @dx.op.unary.f32(i32 23, float %1802), !dx.precise !23
  %1804 = fmul float %1803, 0x3FE2C8B440000000
  %1805 = call float @dx.op.unary.f32(i32 21, float %1804), !dx.precise !23
  %1806 = fmul float %1805, %1783
  br label %1807
; <label>:1807
  %1808 = phi float [ %1806, %1757 ], [ 0.000000e+00, %1703 ]
  %1809 = fadd float %1755, %1808
  %1810 = fcmp ogt float %1705, %1809
  br i1 %1810, label %1811, label %1833
; <label>:1811
  %1812 = call float @dx.op.binary.f32(i32 35, float %1601, float 0.000000e+00), !dx.precise !23
  %1813 = call float @dx.op.unary.f32(i32 23, float %1812), !dx.precise !23
  %1814 = fmul float %1813, 0x3FDAE147A0000000
  %1815 = call float @dx.op.unary.f32(i32 21, float %1814), !dx.precise !23
  %1816 = fadd float %1815, 0x403B2147A0000000
  %1817 = fdiv float 0x4026CA08E0000000, %1816
  %1818 = call float @dx.op.binary.f32(i32 35, float %1809, float 0x3EB0C6F7A0000000), !dx.precise !23
  %1819 = fdiv float 1.000000e+00, %1818
  %1820 = fmul float %1755, 0x3FF23161A0000000
  %1821 = fmul float %1808, 0x3FE2C8B440000000
  %1822 = fadd float %1820, %1821
  %1823 = fmul float %1822, %1817
  %1824 = fmul float %1823, %1819
  %1825 = call float @dx.op.binary.f32(i32 35, float %1824, float 0x3FC3333340000000), !dx.precise !23
  %1826 = fdiv float 1.000000e+00, %1825
  %1827 = fmul float %1705, %1819
  %1828 = call float @dx.op.binary.f32(i32 35, float %1827, float 1.000000e+00), !dx.precise !23
  %1829 = call float @dx.op.unary.f32(i32 23, float %1828), !dx.precise !23
  %1830 = fmul float %1826, %1829
  %1831 = call float @dx.op.unary.f32(i32 21, float %1830), !dx.precise !23
  %1832 = fadd float %1831, -1.000000e+00
  br label %1833
; <label>:1833
  %1834 = phi float [ %1832, %1811 ], [ 0.000000e+00, %1807 ]
  %1835 = call float @dx.op.binary.f32(i32 35, float %1834, float 0.000000e+00), !dx.precise !23
  %1836 = fcmp ogt float %1835, 0.000000e+00
  br i1 %1836, label %1837, label %1848
; <label>:1837
  %1838 = call float @dx.op.binary.f32(i32 35, float %1560, float 0x3D71979980000000), !dx.precise !23
  %1839 = fdiv float %266, %1838
  %1840 = fadd float %1839, -1.000000e+00
  %1841 = fmul float %1835, %1840
  %1842 = fadd float %1835, %1840
  %1843 = fdiv float %1841, %1842
  %1844 = fadd float %1843, 1.000000e+00
  %1845 = fmul float %1553, %1844
  %1846 = fmul float %1554, %1844
  %1847 = fmul float %1555, %1844
  br label %1848
; <label>:1848
  %1849 = phi float [ %1845, %1837 ], [ %1553, %1833 ], [ %1553, %1558 ], [ %1553, %1552 ]
  %1850 = phi float [ %1846, %1837 ], [ %1554, %1833 ], [ %1554, %1558 ], [ %1554, %1552 ]
  %1851 = phi float [ %1847, %1837 ], [ %1555, %1833 ], [ %1555, %1558 ], [ %1555, %1552 ]
  %1852 = call float @dx.op.binary.f32(i32 35, float %1849, float 0.000000e+00), !dx.precise !23
  %1853 = call float @dx.op.binary.f32(i32 35, float %1850, float 0.000000e+00), !dx.precise !23
  %1854 = call float @dx.op.binary.f32(i32 35, float %1851, float 0.000000e+00), !dx.precise !23
  %1855 = call float @dx.op.binary.f32(i32 36, float %1852, float %266), !dx.precise !23
  %1856 = call float @dx.op.binary.f32(i32 36, float %1853, float %266), !dx.precise !23
  %1857 = call float @dx.op.binary.f32(i32 36, float %1854, float %266), !dx.precise !23
  %1858 = fmul float %304, %1855
  %1859 = call float @dx.op.tertiary.f32(i32 46, float %307, float %1856, float %1858), !dx.precise !23
  %1860 = call float @dx.op.tertiary.f32(i32 46, float %310, float %1857, float %1859), !dx.precise !23
  %1861 = fmul float %305, %1855
  %1862 = call float @dx.op.tertiary.f32(i32 46, float %308, float %1856, float %1861), !dx.precise !23
  %1863 = call float @dx.op.tertiary.f32(i32 46, float %311, float %1857, float %1862), !dx.precise !23
  %1864 = fmul float %306, %1855
  %1865 = call float @dx.op.tertiary.f32(i32 46, float %309, float %1856, float %1864), !dx.precise !23
  %1866 = call float @dx.op.tertiary.f32(i32 46, float %312, float %1857, float %1865), !dx.precise !23
  br label %1867
; <label>:1867
  %1868 = phi float [ %906, %905 ], [ %1123, %1122 ], [ %1167, %1165 ], [ %1860, %1848 ], [ 0.000000e+00, %542 ], [ 0.000000e+00, %1107 ]
  %1869 = phi float [ %266, %905 ], [ %266, %1122 ], [ %1166, %1165 ], [ %1863, %1848 ], [ 0.000000e+00, %542 ], [ 0.000000e+00, %1107 ]
  %1870 = phi float [ %907, %905 ], [ %1124, %1122 ], [ %1168, %1165 ], [ %1866, %1848 ], [ 0.000000e+00, %542 ], [ 0.000000e+00, %1107 ]
  %1871 = fmul float %1868, 0x3FFA91C200000000
  %1872 = call float @dx.op.tertiary.f32(i32 46, float 0xBFD42DCD80000000, float %1869, float %1871), !dx.precise !23
  %1873 = call float @dx.op.tertiary.f32(i32 46, float 0xBFCEE9C720000000, float %1870, float %1872), !dx.precise !23
  %1874 = fmul float %1868, 0xBFE51E1D40000000
  %1875 = call float @dx.op.tertiary.f32(i32 46, float 0x3FF9BBF8E0000000, float %1869, float %1874), !dx.precise !23
  %1876 = call float @dx.op.tertiary.f32(i32 46, float 0x3F91B6B900000000, float %1870, float %1875), !dx.precise !23
  %1877 = fmul float %1868, 0x3F826FF080000000
  %1878 = call float @dx.op.tertiary.f32(i32 46, float 0xBF6D384800000000, float %1869, float %1877), !dx.precise !23
  %1879 = call float @dx.op.tertiary.f32(i32 46, float 0x3FED3C90E0000000, float %1870, float %1878), !dx.precise !23
  %1880 = fmul float %1873, 4.800000e+01
  %1881 = fmul float %1876, 4.800000e+01
  %1882 = fmul float %1879, 4.800000e+01
  %1883 = fcmp ogt float %232, 0.000000e+00
  br i1 %1883, label %1884, label %2085
; <label>:1884
  %1885 = fmul float %1880, 0x3FE532D320000000
  %1886 = call float @dx.op.tertiary.f32(i32 46, float 0x3FC1270CC0000000, float %1881, float %1885), !dx.precise !23
  %1887 = call float @dx.op.tertiary.f32(i32 46, float 0x3FC3FDF540000000, float %1882, float %1886), !dx.precise !23
  %1888 = fmul float %1880, 0x3FD16C3200000000
  %1889 = call float @dx.op.tertiary.f32(i32 46, float 0x3FE59213E0000000, float %1881, float %1888), !dx.precise !23
  %1890 = call float @dx.op.tertiary.f32(i32 46, float 0x3FAB7D3140000000, float %1882, float %1889), !dx.precise !23
  %1891 = fmul float %1880, 0xBF76D571A0000000
  %1892 = call float @dx.op.tertiary.f32(i32 46, float 0x3F70A1FCE0000000, float %1881, float %1891), !dx.precise !23
  %1893 = call float @dx.op.tertiary.f32(i32 46, float 0x3FF02A5960000000, float %1882, float %1892), !dx.precise !23
  %1894 = fmul float %1887, 0x3FFB776740000000
  %1895 = call float @dx.op.tertiary.f32(i32 46, float 0xBFD6C34F60000000, float %1890, float %1894), !dx.precise !23
  %1896 = call float @dx.op.tertiary.f32(i32 46, float 0xBFD0372740000000, float %1893, float %1895), !dx.precise !23
  %1897 = fmul float %1887, 0xBFE5557A60000000
  %1898 = call float @dx.op.tertiary.f32(i32 46, float 0x3FF9DD1B60000000, float %1890, float %1897), !dx.precise !23
  %1899 = call float @dx.op.tertiary.f32(i32 46, float 0x3F9025A140000000, float %1893, float %1898), !dx.precise !23
  %1900 = fmul float %1887, 0x3F92102EC0000000
  %1901 = call float @dx.op.tertiary.f32(i32 46, float 0xBFA5E607A0000000, float %1890, float %1900), !dx.precise !23
  %1902 = call float @dx.op.tertiary.f32(i32 46, float 0x3FEE25B580000000, float %1893, float %1901), !dx.precise !23
  %1903 = fmul float %1896, 0x3FDA600000000000
  %1904 = call float @dx.op.tertiary.f32(i32 46, float 0x3FE0C40000000000, float %1899, float %1903), !dx.precise !23
  %1905 = call float @dx.op.tertiary.f32(i32 46, float 0x3FB0600000000000, float %1902, float %1904), !dx.precise !23
  %1906 = fmul float %1896, 0x3FC5580000000000
  %1907 = call float @dx.op.tertiary.f32(i32 46, float 0x3FE70E0000000000, float %1899, float %1906), !dx.precise !23
  %1908 = call float @dx.op.tertiary.f32(i32 46, float 0x3FBCE00000000000, float %1902, float %1907), !dx.precise !23
  %1909 = fmul float %1896, 0x3F98C00000000000
  %1910 = call float @dx.op.tertiary.f32(i32 46, float 0x3FB3500000000000, float %1899, float %1909), !dx.precise !23
  %1911 = call float @dx.op.tertiary.f32(i32 46, float 0x3FECD00000000000, float %1902, float %1910), !dx.precise !23
  %1912 = fmul float %1905, 0x4000AAAAA0000000
  %1913 = fmul float %1908, 0x4000AAAAA0000000
  %1914 = fmul float %1911, 0x4000AAAAA0000000
  %1915 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %1912), !dx.precise !23
  %1916 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %1913), !dx.precise !23
  %1917 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %1914), !dx.precise !23
  %1918 = call float @dx.op.binary.f32(i32 35, float %1915, float 0.000000e+00), !dx.precise !23
  %1919 = call float @dx.op.binary.f32(i32 35, float %1916, float 0.000000e+00), !dx.precise !23
  %1920 = call float @dx.op.binary.f32(i32 35, float %1917, float 0.000000e+00), !dx.precise !23
  %1921 = fmul float %1918, 0x3F1A36E2E0000000
  %1922 = fmul float %1919, 0x3F1A36E2E0000000
  %1923 = fmul float %1920, 0x3F1A36E2E0000000
  %1924 = call float @dx.op.unary.f32(i32 23, float %1921), !dx.precise !23
  %1925 = call float @dx.op.unary.f32(i32 23, float %1922), !dx.precise !23
  %1926 = call float @dx.op.unary.f32(i32 23, float %1923), !dx.precise !23
  %1927 = fmul float %1924, 0x3FC4640000000000
  %1928 = fmul float %1925, 0x3FC4640000000000
  %1929 = fmul float %1926, 0x3FC4640000000000
  %1930 = call float @dx.op.unary.f32(i32 21, float %1927), !dx.precise !23
  %1931 = call float @dx.op.unary.f32(i32 21, float %1928), !dx.precise !23
  %1932 = call float @dx.op.unary.f32(i32 21, float %1929), !dx.precise !23
  %1933 = fmul float %1930, 0x4032DA0000000000
  %1934 = fmul float %1931, 0x4032DA0000000000
  %1935 = fmul float %1932, 0x4032DA0000000000
  %1936 = fadd float %1933, 8.359375e-01
  %1937 = fadd float %1934, 8.359375e-01
  %1938 = fadd float %1935, 8.359375e-01
  %1939 = fmul float %1930, 1.868750e+01
  %1940 = fmul float %1931, 1.868750e+01
  %1941 = fmul float %1932, 1.868750e+01
  %1942 = fadd float %1939, 1.000000e+00
  %1943 = fadd float %1940, 1.000000e+00
  %1944 = fadd float %1941, 1.000000e+00
  %1945 = fdiv float %1936, %1942
  %1946 = fdiv float %1937, %1943
  %1947 = fdiv float %1938, %1944
  %1948 = call float @dx.op.unary.f32(i32 23, float %1945), !dx.precise !23
  %1949 = call float @dx.op.unary.f32(i32 23, float %1946), !dx.precise !23
  %1950 = call float @dx.op.unary.f32(i32 23, float %1947), !dx.precise !23
  %1951 = fmul float %1948, 7.884375e+01
  %1952 = fmul float %1949, 7.884375e+01
  %1953 = fmul float %1950, 7.884375e+01
  %1954 = call float @dx.op.unary.f32(i32 21, float %1951), !dx.precise !23
  %1955 = call float @dx.op.unary.f32(i32 21, float %1952), !dx.precise !23
  %1956 = call float @dx.op.unary.f32(i32 21, float %1953), !dx.precise !23
  %1957 = fmul float %1954, 5.000000e-01
  %1958 = call float @dx.op.tertiary.f32(i32 46, float 5.000000e-01, float %1955, float %1957), !dx.precise !23
  %1959 = call float @dx.op.tertiary.f32(i32 46, float 0.000000e+00, float %1956, float %1958), !dx.precise !23
  %1960 = fmul float %1954, 0x3FF9D20000000000
  %1961 = call float @dx.op.tertiary.f32(i32 46, float 0xC00A968000000000, float %1955, float %1960), !dx.precise !23
  %1962 = call float @dx.op.tertiary.f32(i32 46, float 0x3FFB5B0000000000, float %1956, float %1961), !dx.precise !23
  %1963 = fmul float %1954, 0x4011834000000000
  %1964 = call float @dx.op.tertiary.f32(i32 46, float 0xC010FB8000000000, float %1955, float %1963), !dx.precise !23
  %1965 = call float @dx.op.tertiary.f32(i32 46, float 0xBFC0F80000000000, float %1956, float %1964), !dx.precise !23
  %1966 = call float @dx.op.dot3.f32(i32 55, float %1880, float %1881, float %1882, float 0x3FD16C3200000000, float 0x3FE59213E0000000, float 0x3FAB7D3140000000), !dx.precise !23
  %1967 = call float @dx.op.binary.f32(i32 35, float 0x3E45798EE0000000, float %1966), !dx.precise !23
  %1968 = fdiv float %1967, 0x4013333340000000
  %1969 = call float @dx.op.unary.f32(i32 23, float %1968), !dx.precise !23
  %1970 = fsub float %242, %241
  %1971 = fsub float %1969, %241
  %1972 = fdiv float %1971, %1970
  %1973 = call float @dx.op.unary.f32(i32 7, float %1972), !dx.precise !23
  %1974 = fmul float %1973, 2.000000e+00
  %1975 = fsub float 3.000000e+00, %1974
  %1976 = fmul float %1973, %1975
  %1977 = fmul float %1973, %1976
  %1978 = fsub float %247, %246
  %1979 = fsub float %1969, %246
  %1980 = fdiv float %1979, %1978
  %1981 = call float @dx.op.unary.f32(i32 7, float %1980), !dx.precise !23
  %1982 = fmul float %1981, 2.000000e+00
  %1983 = fsub float 3.000000e+00, %1982
  %1984 = fmul float %1981, %1983
  %1985 = fmul float %1981, %1984
  %1986 = fsub float 1.000000e+00, %1985
  %1987 = fmul float %1977, %1986
  %1988 = fmul float %250, 0x3FD32E4120000000
  %1989 = fmul float %1962, %1962
  %1990 = fmul float %1965, %1965
  %1991 = fadd float %1989, %1990
  %1992 = call float @dx.op.unary.f32(i32 24, float %1991), !dx.precise !23
  %1993 = call float @dx.op.binary.f32(i32 35, float %1959, float %1988), !dx.precise !23
  %1994 = call float @dx.op.binary.f32(i32 35, float %1993, float 0x3F1A36E2E0000000), !dx.precise !23
  %1995 = fdiv float %1992, %1994
  %1996 = fsub float %237, %236
  %1997 = fsub float %1995, %236
  %1998 = fdiv float %1997, %1996
  %1999 = call float @dx.op.unary.f32(i32 7, float %1998), !dx.precise !23
  %2000 = fmul float %1999, 2.000000e+00
  %2001 = fsub float 3.000000e+00, %2000
  %2002 = fmul float %1999, %2001
  %2003 = fmul float %1999, %2002
  %2004 = fsub float 1.000000e+00, %2003
  %2005 = fmul float %232, %1987
  %2006 = fmul float %2005, %2004
  %2007 = fadd float %2006, 1.000000e+00
  %2008 = fmul float %1962, %2007
  %2009 = fmul float %1965, %2007
  %2010 = call float @dx.op.tertiary.f32(i32 46, float 0x3F81A19D60000000, float %2008, float %1959), !dx.precise !23
  %2011 = call float @dx.op.tertiary.f32(i32 46, float 0x3FBC6C7000000000, float %2009, float %2010), !dx.precise !23
  %2012 = call float @dx.op.tertiary.f32(i32 46, float 0xBF81A19D60000000, float %2008, float %1959), !dx.precise !23
  %2013 = call float @dx.op.tertiary.f32(i32 46, float 0xBFBC6C7000000000, float %2009, float %2012), !dx.precise !23
  %2014 = call float @dx.op.tertiary.f32(i32 46, float 0x3FE1EBC6E0000000, float %2008, float %1959), !dx.precise !23
  %2015 = call float @dx.op.tertiary.f32(i32 46, float 0xBFD48527E0000000, float %2009, float %2014), !dx.precise !23
  %2016 = call float @dx.op.unary.f32(i32 7, float %2011), !dx.precise !23
  %2017 = call float @dx.op.unary.f32(i32 7, float %2013), !dx.precise !23
  %2018 = call float @dx.op.unary.f32(i32 7, float %2015), !dx.precise !23
  %2019 = call float @dx.op.unary.f32(i32 23, float %2016), !dx.precise !23
  %2020 = call float @dx.op.unary.f32(i32 23, float %2017), !dx.precise !23
  %2021 = call float @dx.op.unary.f32(i32 23, float %2018), !dx.precise !23
  %2022 = fmul float %2019, 0x3F89F9B580000000
  %2023 = fmul float %2020, 0x3F89F9B580000000
  %2024 = fmul float %2021, 0x3F89F9B580000000
  %2025 = call float @dx.op.unary.f32(i32 21, float %2022), !dx.precise !23
  %2026 = call float @dx.op.unary.f32(i32 21, float %2023), !dx.precise !23
  %2027 = call float @dx.op.unary.f32(i32 21, float %2024), !dx.precise !23
  %2028 = fadd float %2025, -8.359375e-01
  %2029 = fadd float %2026, -8.359375e-01
  %2030 = fadd float %2027, -8.359375e-01
  %2031 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %2028), !dx.precise !23
  %2032 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %2029), !dx.precise !23
  %2033 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %2030), !dx.precise !23
  %2034 = fmul float %2025, 1.868750e+01
  %2035 = fmul float %2026, 1.868750e+01
  %2036 = fmul float %2027, 1.868750e+01
  %2037 = fsub float 0x4032DA0000000000, %2034
  %2038 = fsub float 0x4032DA0000000000, %2035
  %2039 = fsub float 0x4032DA0000000000, %2036
  %2040 = fdiv float %2031, %2037
  %2041 = fdiv float %2032, %2038
  %2042 = fdiv float %2033, %2039
  %2043 = call float @dx.op.unary.f32(i32 23, float %2040), !dx.precise !23
  %2044 = call float @dx.op.unary.f32(i32 23, float %2041), !dx.precise !23
  %2045 = call float @dx.op.unary.f32(i32 23, float %2042), !dx.precise !23
  %2046 = fmul float %2043, 0x40191C0D60000000
  %2047 = fmul float %2044, 0x40191C0D60000000
  %2048 = fmul float %2045, 0x40191C0D60000000
  %2049 = call float @dx.op.unary.f32(i32 21, float %2046), !dx.precise !23
  %2050 = call float @dx.op.unary.f32(i32 21, float %2047), !dx.precise !23
  %2051 = call float @dx.op.unary.f32(i32 21, float %2048), !dx.precise !23
  %2052 = fmul float %2049, 1.000000e+04
  %2053 = fmul float %2050, 1.000000e+04
  %2054 = fmul float %2051, 1.000000e+04
  %2055 = fmul float %2052, 0x400B7E2BA0000000
  %2056 = call float @dx.op.tertiary.f32(i32 46, float 0xC0040D36C0000000, float %2053, float %2055), !dx.precise !23
  %2057 = call float @dx.op.tertiary.f32(i32 46, float 0x3FB1E163C0000000, float %2054, float %2056), !dx.precise !23
  %2058 = fmul float %2052, 0xBFE9529260000000
  %2059 = call float @dx.op.tertiary.f32(i32 46, float 0x3FFFBCD3E0000000, float %2053, float %2058), !dx.precise !23
  %2060 = call float @dx.op.tertiary.f32(i32 46, float 0xBFC89C5520000000, float %2054, float %2059), !dx.precise !23
  %2061 = fmul float %2052, 0xBF9A929C40000000
  %2062 = call float @dx.op.tertiary.f32(i32 46, float 0xBFB95268C0000000, float %2053, float %2061), !dx.precise !23
  %2063 = call float @dx.op.tertiary.f32(i32 46, float 0x3FF1FF7100000000, float %2054, float %2062), !dx.precise !23
  %2064 = fmul float %2057, 0x3FE461F5E0000000
  %2065 = call float @dx.op.tertiary.f32(i32 46, float 0x3FC282CE80000000, float %2060, float %2064), !dx.precise !23
  %2066 = call float @dx.op.tertiary.f32(i32 46, float 0x3FC59DE440000000, float %2063, float %2065), !dx.precise !23
  %2067 = fmul float %2057, 0x3FD0D01480000000
  %2068 = call float @dx.op.tertiary.f32(i32 46, float 0x3FE5B22900000000, float %2060, float %2067), !dx.precise !23
  %2069 = call float @dx.op.tertiary.f32(i32 46, float 0x3FAE5CCB60000000, float %2063, float %2068), !dx.precise !23
  %2070 = fmul float %2057, 0.000000e+00
  %2071 = call float @dx.op.tertiary.f32(i32 46, float 0x3F9CBF1680000000, float %2060, float %2070), !dx.precise !23
  %2072 = call float @dx.op.tertiary.f32(i32 46, float 0x3FF0F9CB80000000, float %2063, float %2071), !dx.precise !23
  %2073 = fmul float %2066, 0x3FFA41A1C0000000
  %2074 = call float @dx.op.tertiary.f32(i32 46, float 0xBFD4C993C0000000, float %2069, float %2073), !dx.precise !23
  %2075 = call float @dx.op.tertiary.f32(i32 46, float 0xBFCE432A20000000, float %2072, float %2074), !dx.precise !23
  %2076 = fmul float %2066, 0xBFE53CB9E0000000
  %2077 = call float @dx.op.tertiary.f32(i32 46, float 0x3FF9D86600000000, float %2069, float %2076), !dx.precise !23
  %2078 = call float @dx.op.tertiary.f32(i32 46, float 0x3F91289380000000, float %2072, float %2077), !dx.precise !23
  %2079 = fmul float %2066, 0x3F8801A600000000
  %2080 = call float @dx.op.tertiary.f32(i32 46, float 0xBF80F76F00000000, float %2069, float %2079), !dx.precise !23
  %2081 = call float @dx.op.tertiary.f32(i32 46, float 0x3FEFA0EE40000000, float %2072, float %2080), !dx.precise !23
  %2082 = fdiv float %2075, 0x4000AAAAA0000000
  %2083 = fdiv float %2078, 0x4000AAAAA0000000
  %2084 = fdiv float %2081, 0x4000AAAAA0000000
  br label %2085
; <label>:2085
  %2086 = phi float [ %2082, %1884 ], [ %1880, %1867 ]
  %2087 = phi float [ %2083, %1884 ], [ %1881, %1867 ]
  %2088 = phi float [ %2084, %1884 ], [ %1882, %1867 ]
  %2089 = fdiv float %2086, 4.800000e+01
  %2090 = fdiv float %2087, 4.800000e+01
  %2091 = fdiv float %2088, 4.800000e+01
  br label %4990
; <label>:2092
  %2093 = icmp eq i32 %36, 3
  br i1 %2093, label %2094, label %2934
; <label>:2094
  %2095 = fdiv float %217, 0x3FEDC28F60000000
  %2096 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %3, i32 2)
  %2097 = extractvalue %dx.types.CBufRet.f32 %2096, 0
  %2098 = fmul float %2095, %2097
  %2099 = extractvalue %dx.types.CBufRet.f32 %257, 3
  %2100 = extractvalue %dx.types.CBufRet.f32 %257, 2
  %2101 = extractvalue %dx.types.CBufRet.f32 %257, 1
  %2102 = fmul float %214, 0x3FF8E76C80000000
  %2103 = fmul float %214, 0xC00A9E6A00000000
  %2104 = call float @dx.op.unary.f32(i32 21, float %2103), !dx.precise !23
  %2105 = fdiv float %256, %253
  %2106 = call float @dx.op.binary.f32(i32 35, float %2105, float 0x3FC70A45E0000000), !dx.precise !23
  %2107 = fdiv float %2106, 0x3FC70A3D80000000
  %2108 = call float @dx.op.unary.f32(i32 23, float %2107), !dx.precise !23
  %2109 = fmul float %2108, 0x3FD3441360000000
  %2110 = fdiv float 0x3FFD9999A0000000, %2109
  %2111 = call float @dx.op.binary.f32(i32 35, float %2110, float 1.000000e+00), !dx.precise !23
  %2112 = fdiv float 0x3FC70A3D80000000, %2106
  %2113 = call float @dx.op.unary.f32(i32 23, float %2112), !dx.precise !23
  %2114 = fmul float %2111, %2113
  %2115 = call float @dx.op.unary.f32(i32 21, float %2114), !dx.precise !23
  %2116 = fdiv float %2104, %2106
  %2117 = call float @dx.op.unary.f32(i32 23, float %2116), !dx.precise !23
  %2118 = fmul float %2111, %2117
  %2119 = call float @dx.op.unary.f32(i32 21, float %2118), !dx.precise !23
  %2120 = fsub float 1.000000e+00, %2119
  %2121 = fdiv float %2120, %2102
  %2122 = fdiv float %2104, 0x3FC70A3D80000000
  %2123 = call float @dx.op.unary.f32(i32 23, float %2122), !dx.precise !23
  %2124 = fmul float %2121, %2123
  %2125 = call float @dx.op.unary.f32(i32 21, float %2124), !dx.precise !23
  %2126 = fdiv float %2121, %2111
  %2127 = fsub float 1.000000e+00, %2115
  %2128 = fdiv float %2127, %2120
  %2129 = call float @dx.op.unary.f32(i32 23, float %2128), !dx.precise !23
  %2130 = fmul float %2126, %2129
  %2131 = call float @dx.op.unary.f32(i32 21, float %2130), !dx.precise !23
  %2132 = fmul float %2125, %2131
  %2133 = fmul float %259, %2132
  %2134 = call float @dx.op.binary.f32(i32 35, float %2101, float 0x3F1A36E2E0000000), !dx.precise !23
  %2135 = call float @dx.op.binary.f32(i32 35, float %2100, float 0.000000e+00), !dx.precise !23
  %2136 = call float @dx.op.binary.f32(i32 35, float %2099, float 0x3F1A36E2E0000000), !dx.precise !23
  %2137 = call float @dx.op.binary.f32(i32 35, float %2098, float 0.000000e+00), !dx.precise !23
  %2138 = fmul float %2137, 0x3FECCCCCC0000000
  %2139 = fmul float %2102, %2127
  %2140 = fdiv float %2139, %2120
  %2141 = fmul float %205, 0x40042C69E0000000
  %2142 = call float @dx.op.tertiary.f32(i32 46, float 0xBFF22566A0000000, float %206, float %2141), !dx.precise !23
  %2143 = call float @dx.op.tertiary.f32(i32 46, float 0xBFD8CDB440000000, float %207, float %2142), !dx.precise !23
  %2144 = fmul float %205, 0xBFD1B1D860000000
  %2145 = call float @dx.op.tertiary.f32(i32 46, float 0x3FF5F6A860000000, float %206, float %2144), !dx.precise !23
  %2146 = call float @dx.op.tertiary.f32(i32 46, float 0xBFB8A32140000000, float %207, float %2145), !dx.precise !23
  %2147 = fmul float %205, 0xBF8F7E8AA0000000
  %2148 = call float @dx.op.tertiary.f32(i32 46, float 0xBFC394B220000000, float %206, float %2147), !dx.precise !23
  %2149 = call float @dx.op.tertiary.f32(i32 46, float 0x3FF2B19360000000, float %207, float %2148), !dx.precise !23
  %2150 = call float @dx.op.binary.f32(i32 35, float %2136, float 0x3F1A36E2E0000000), !dx.precise !23
  %2151 = fmul float %2133, %2143
  %2152 = fmul float %2133, %2146
  %2153 = fmul float %2133, %2149
  %2154 = fmul float %2151, 0x3FD16EBFE0000000
  %2155 = call float @dx.op.tertiary.f32(i32 46, float 0x3FE4FC31E0000000, float %2152, float %2154), !dx.precise !23
  %2156 = call float @dx.op.tertiary.f32(i32 46, float 0x3FB2637240000000, float %2153, float %2155), !dx.precise !23
  %2157 = fmul float %2151, 0x3FB960B3A0000000
  %2158 = call float @dx.op.tertiary.f32(i32 46, float 0x3FE8E18B60000000, float %2152, float %2157), !dx.precise !23
  %2159 = call float @dx.op.tertiary.f32(i32 46, float 0x3FBF92F1E0000000, float %2153, float %2158), !dx.precise !23
  %2160 = fmul float %2151, 0x3F9B777640000000
  %2161 = call float @dx.op.tertiary.f32(i32 46, float 0x3FB7B49DE0000000, float %2152, float %2160), !dx.precise !23
  %2162 = call float @dx.op.tertiary.f32(i32 46, float 0x3FEC2DB0A0000000, float %2153, float %2161), !dx.precise !23
  %2163 = call float @dx.op.binary.f32(i32 35, float %2156, float 0.000000e+00), !dx.precise !23
  %2164 = call float @dx.op.binary.f32(i32 35, float %2159, float 0.000000e+00), !dx.precise !23
  %2165 = call float @dx.op.binary.f32(i32 35, float %2162, float 0.000000e+00), !dx.precise !23
  %2166 = fdiv float %2163, 0x3FC70A3D80000000
  %2167 = fdiv float %2164, 0x3FC70A3D80000000
  %2168 = fdiv float %2165, 0x3FC70A3D80000000
  %2169 = fcmp une float %2134, 1.000000e+00
  %2170 = fcmp une float %2135, 1.000000e+00
  %2171 = or i1 %2169, %2170
  br i1 %2171, label %2172, label %2251
; <label>:2172
  %2173 = call float @dx.op.dot3.f32(i32 55, float 0x3FE658ABA0000000, float 0x3FD34EA860000000, float 0.000000e+00, float %2166, float %2167, float %2168), !dx.precise !23
  %2174 = fmul float %2173, 0x3FC83385E0000000
  br i1 %2169, label %2175, label %2203
; <label>:2175
  %2176 = fdiv float %2174, 0x3FC83385E0000000
  %2177 = fcmp ogt float %2174, 0x3FC83385E0000000
  %2178 = call float @dx.op.unary.f32(i32 23, float %2176), !dx.precise !23
  br i1 %2177, label %2179, label %2182
; <label>:2179
  %2180 = fdiv float %2178, 0x40033952A0000000
  %2181 = call float @dx.op.unary.f32(i32 7, float %2180), !dx.precise !23
  br label %2182
; <label>:2182
  %2183 = phi float [ %2181, %2179 ], [ 0.000000e+00, %2175 ]
  %2184 = fmul float %2183, %2183
  %2185 = fmul float %2183, %2184
  %2186 = fmul float %2183, 6.000000e+00
  %2187 = fadd float %2186, -1.500000e+01
  %2188 = fmul float %2183, %2187
  %2189 = fadd float %2188, 1.000000e+01
  %2190 = fmul float %2185, %2189
  %2191 = fadd float %2134, -1.000000e+00
  %2192 = call float @dx.op.unary.f32(i32 6, float %2191), !dx.precise !23
  %2193 = fmul float %2178, %2192
  %2194 = call float @dx.op.unary.f32(i32 21, float %2193), !dx.precise !23
  %2195 = fcmp ogt float %2134, 1.000000e+00
  %2196 = fadd float %2194, -1.000000e+00
  %2197 = fmul float %2196, %2190
  %2198 = fadd float %2197, 1.000000e+00
  br i1 %2195, label %2199, label %2201
; <label>:2199
  %2200 = fmul float %2174, %2198
  br label %2203
; <label>:2201
  %2202 = fdiv float %2174, %2198
  br label %2203
; <label>:2203
  %2204 = phi float [ %2174, %2172 ], [ %2200, %2199 ], [ %2202, %2201 ]
  br i1 %2170, label %2205, label %2243
; <label>:2205
  %2206 = fdiv float %2204, 0x3FC83385E0000000
  %2207 = fcmp ogt float %2204, 0x3F883385E0000000
  br i1 %2207, label %2210, label %2208
; <label>:2208
  %2209 = call float @dx.op.unary.f32(i32 23, float %2206), !dx.precise !23
  br label %2214
; <label>:2210
  %2211 = call float @dx.op.unary.f32(i32 23, float %2206), !dx.precise !23
  %2212 = fmul float %2211, -2.500000e-01
  %2213 = call float @dx.op.unary.f32(i32 7, float %2212), !dx.precise !23
  br label %2214
; <label>:2214
  %2215 = phi float [ %2209, %2208 ], [ %2211, %2210 ]
  %2216 = phi float [ 1.000000e+00, %2208 ], [ %2213, %2210 ]
  %2217 = fmul float %2216, %2216
  %2218 = fmul float %2216, %2217
  %2219 = fmul float %2216, 6.000000e+00
  %2220 = fadd float %2219, -1.500000e+01
  %2221 = fmul float %2216, %2220
  %2222 = fadd float %2221, 1.000000e+01
  %2223 = fmul float %2218, %2222
  %2224 = fcmp ogt float %2135, 1.000000e+00
  br i1 %2224, label %2225, label %2232
; <label>:2225
  %2226 = fmul float %2204, 0x3FEEDB2640000000
  %2227 = fsub float 2.000000e+00, %2135
  %2228 = fmul float %2227, %2215
  %2229 = call float @dx.op.unary.f32(i32 21, float %2228), !dx.precise !23
  %2230 = fmul float %2229, 0x3F7BAF5A20000000
  %2231 = fadd float %2226, %2230
  br label %2238
; <label>:2232
  %2233 = fmul float %2204, 0x3FF0926CE0000000
  %2234 = fmul float %2135, %2215
  %2235 = call float @dx.op.unary.f32(i32 21, float %2234), !dx.precise !23
  %2236 = fmul float %2235, 0x3F7BAF5A20000000
  %2237 = fsub float %2233, %2236
  br label %2238
; <label>:2238
  %2239 = phi float [ %2231, %2225 ], [ %2237, %2232 ]
  %2240 = fsub float %2239, %2204
  %2241 = fmul float %2223, %2240
  %2242 = fadd float %2204, %2241
  br label %2243
; <label>:2243
  %2244 = phi float [ %2242, %2238 ], [ %2204, %2203 ]
  %2245 = fcmp une float %2174, 0.000000e+00
  br i1 %2245, label %2246, label %2251
; <label>:2246
  %2247 = fdiv float %2244, %2174
  %2248 = fmul float %2166, %2247
  %2249 = fmul float %2167, %2247
  %2250 = fmul float %2168, %2247
  br label %2251
; <label>:2251
  %2252 = phi float [ %2248, %2246 ], [ %2166, %2243 ], [ %2166, %2094 ]
  %2253 = phi float [ %2249, %2246 ], [ %2167, %2243 ], [ %2167, %2094 ]
  %2254 = phi float [ %2250, %2246 ], [ %2168, %2243 ], [ %2168, %2094 ]
  %2255 = fcmp une float %2138, %2150
  br i1 %2255, label %2256, label %2268
; <label>:2256
  %2257 = call float @dx.op.dot3.f32(i32 55, float 0x3FE658ABA0000000, float 0x3FD34EA860000000, float 0.000000e+00, float %2252, float %2253, float %2254), !dx.precise !23
  %2258 = fsub float %2252, %2257
  %2259 = fsub float %2253, %2257
  %2260 = fsub float %2254, %2257
  %2261 = fdiv float %2138, %2150
  %2262 = fmul float %2261, %2258
  %2263 = fmul float %2261, %2259
  %2264 = fmul float %2261, %2260
  %2265 = fadd float %2257, %2262
  %2266 = fadd float %2257, %2263
  %2267 = fadd float %2257, %2264
  br label %2268
; <label>:2268
  %2269 = phi float [ %2265, %2256 ], [ %2252, %2251 ]
  %2270 = phi float [ %2266, %2256 ], [ %2253, %2251 ]
  %2271 = phi float [ %2267, %2256 ], [ %2254, %2251 ]
  %2272 = fcmp oeq float %2269, 0.000000e+00
  %2273 = fcmp oeq float %2270, 0.000000e+00
  %2274 = fcmp oeq float %2271, 0.000000e+00
  %2275 = and i1 %2272, %2273
  %2276 = and i1 %2275, %2274
  br i1 %2276, label %2709, label %2277
; <label>:2277
  br i1 %2255, label %2278, label %2302
; <label>:2278
  %2279 = fcmp ole float %2269, 0.000000e+00
  %2280 = fcmp ole float %2270, 0.000000e+00
  %2281 = fcmp ole float %2271, 0.000000e+00
  %2282 = or i1 %2279, %2280
  %2283 = or i1 %2282, %2281
  br i1 %2283, label %2284, label %2306, !dx.controlflow.hints !32
; <label>:2284
  %2285 = call float @dx.op.binary.f32(i32 36, float %2270, float %2271), !dx.precise !23
  %2286 = call float @dx.op.binary.f32(i32 36, float %2269, float %2285), !dx.precise !23
  %2287 = fsub float %2269, %2286
  %2288 = fsub float %2270, %2286
  %2289 = fsub float %2271, %2286
  %2290 = fsub float 1.000000e+00, %2286
  %2291 = fdiv float %2287, %2290
  %2292 = fdiv float %2288, %2290
  %2293 = fdiv float %2289, %2290
  %2294 = fsub float -0.000000e+00, %2286
  %2295 = call float @dx.op.binary.f32(i32 35, float %2294, float 0.000000e+00), !dx.precise !23
  %2296 = fadd float %2291, %2295
  %2297 = fadd float %2292, %2295
  %2298 = fadd float %2293, %2295
  %2299 = call float @dx.op.binary.f32(i32 35, float %2296, float 0x3810000000000000), !dx.precise !23
  %2300 = call float @dx.op.binary.f32(i32 35, float %2297, float 0x3810000000000000), !dx.precise !23
  %2301 = call float @dx.op.binary.f32(i32 35, float %2298, float 0x3810000000000000), !dx.precise !23
  br label %2306
; <label>:2302
  %2303 = call float @dx.op.binary.f32(i32 35, float %2269, float 0x3810000000000000), !dx.precise !23
  %2304 = call float @dx.op.binary.f32(i32 35, float %2270, float 0x3810000000000000), !dx.precise !23
  %2305 = call float @dx.op.binary.f32(i32 35, float %2271, float 0x3810000000000000), !dx.precise !23
  br label %2306
; <label>:2306
  %2307 = phi float [ %2299, %2284 ], [ %2269, %2278 ], [ %2303, %2302 ]
  %2308 = phi float [ %2300, %2284 ], [ %2270, %2278 ], [ %2304, %2302 ]
  %2309 = phi float [ %2301, %2284 ], [ %2271, %2278 ], [ %2305, %2302 ]
  %2310 = fmul float %2140, %2150
  %2311 = call float @dx.op.unary.f32(i32 21, float %2113), !dx.precise !23
  %2312 = fsub float 1.000000e+00, %2311
  %2313 = fdiv float %2310, %2312
  %2314 = fcmp olt float %2307, %2308
  br i1 %2314, label %2315, label %2316
; <label>:2315
  br label %2316
; <label>:2316
  %2317 = phi float [ 0xC001948840000000, %2315 ], [ 0x4008BE1FE0000000, %2306 ]
  %2318 = phi float [ 0x3FF6801160000000, %2315 ], [ 0xBFCEF7E420000000, %2306 ]
  %2319 = phi float [ 0x3FA312CA40000000, %2315 ], [ 0xBFAB5DBE00000000, %2306 ]
  %2320 = phi float [ 0x4008BE1FE0000000, %2315 ], [ 0xC001948840000000, %2306 ]
  %2321 = phi float [ 0xBFCEF7E420000000, %2315 ], [ 0x3FF6801160000000, %2306 ]
  %2322 = phi float [ 0xBFAB5DBE00000000, %2315 ], [ 0x3FA312CA40000000, %2306 ]
  %2323 = phi float [ %2308, %2315 ], [ %2307, %2306 ]
  %2324 = phi float [ %2307, %2315 ], [ %2308, %2306 ]
  %2325 = phi float [ 0x3FD34EA860000000, %2315 ], [ 0x3FE658ABA0000000, %2306 ]
  %2326 = phi float [ 0x3FE658ABA0000000, %2315 ], [ 0x3FD34EA860000000, %2306 ]
  %2327 = fcmp olt float %2323, %2309
  br i1 %2327, label %2328, label %2329
; <label>:2328
  br label %2329
; <label>:2329
  %2330 = phi float [ 0x3FBACD0EC0000000, %2328 ], [ %2317, %2316 ]
  %2331 = phi float [ 0xBFC508A8A0000000, %2328 ], [ %2318, %2316 ]
  %2332 = phi float [ 0x3FF04257C0000000, %2328 ], [ %2319, %2316 ]
  %2333 = phi float [ %2317, %2328 ], [ 0x3FBACD0EC0000000, %2316 ]
  %2334 = phi float [ %2318, %2328 ], [ 0xBFC508A8A0000000, %2316 ]
  %2335 = phi float [ %2319, %2328 ], [ 0x3FF04257C0000000, %2316 ]
  %2336 = phi float [ %2309, %2328 ], [ %2323, %2316 ]
  %2337 = phi float [ %2323, %2328 ], [ %2309, %2316 ]
  %2338 = phi float [ 0.000000e+00, %2328 ], [ %2325, %2316 ]
  %2339 = phi float [ %2325, %2328 ], [ 0.000000e+00, %2316 ]
  %2340 = fdiv float 1.000000e+00, %2336
  %2341 = fmul float %2324, %2340
  %2342 = fmul float %2337, %2340
  %2343 = fmul float %2326, %2341
  %2344 = fadd float %2338, %2343
  %2345 = fmul float %2339, %2342
  %2346 = fadd float %2345, %2344
  %2347 = fmul float %2336, %2346
  %2348 = fcmp ogt float %2347, 0x39B4484C00000000
  %2349 = fcmp olt float %2347, 0x46293E5940000000
  %2350 = and i1 %2348, %2349
  br i1 %2350, label %2351, label %2353
; <label>:2351
  %2352 = call float @dx.op.unary.f32(i32 23, float %2347), !dx.precise !23
  br label %2357
; <label>:2353
  %2354 = call float @dx.op.unary.f32(i32 23, float %2346), !dx.precise !23
  %2355 = call float @dx.op.unary.f32(i32 23, float %2336), !dx.precise !23
  %2356 = fadd float %2354, %2355
  br label %2357
; <label>:2357
  %2358 = phi float [ %2352, %2351 ], [ %2356, %2353 ]
  %2359 = call float @dx.op.unary.f32(i32 23, float %2311), !dx.precise !23
  %2360 = call float @dx.op.unary.f32(i32 23, float %2312), !dx.precise !23
  %2361 = fsub float %2359, %2360
  %2362 = fmul float %2313, %2358
  %2363 = fadd float %2362, %2361
  %2364 = call float @dx.op.unary.f32(i32 6, float %2363), !dx.precise !23
  %2365 = fsub float -0.000000e+00, %2364
  %2366 = call float @dx.op.unary.f32(i32 21, float %2365), !dx.precise !23
  %2367 = fadd float %2366, 1.000000e+00
  %2368 = fdiv float 1.000000e+00, %2367
  %2369 = fmul float %2366, %2368
  %2370 = fcmp oge float %2363, 0.000000e+00
  %2371 = select i1 %2370, float %2368, float %2369
  %2372 = fcmp oeq float %2371, 0.000000e+00
  %2373 = fcmp oeq float %2371, 1.000000e+00
  %2374 = or i1 %2372, %2373
  br i1 %2374, label %2375, label %2377
; <label>:2375
  %2376 = fmul float %2106, %2371
  br label %2709
; <label>:2377
  %2378 = select i1 %2370, float %2369, float %2368
  %2379 = fmul float %2313, %2378
  %2380 = fcmp oge float %2341, 0x3810000000000000
  %2381 = fcmp oge float %2342, 0x3810000000000000
  %2382 = and i1 %2380, %2381
  br i1 %2382, label %2383, label %2386
; <label>:2383
  %2384 = call float @dx.op.unary.f32(i32 23, float %2341), !dx.precise !23
  %2385 = call float @dx.op.unary.f32(i32 23, float %2342), !dx.precise !23
  br label %2392
; <label>:2386
  %2387 = call float @dx.op.unary.f32(i32 23, float %2324), !dx.precise !23
  %2388 = call float @dx.op.unary.f32(i32 23, float %2337), !dx.precise !23
  %2389 = call float @dx.op.unary.f32(i32 23, float %2336), !dx.precise !23
  %2390 = fsub float %2387, %2389
  %2391 = fsub float %2388, %2389
  br label %2392
; <label>:2392
  %2393 = phi float [ %2384, %2383 ], [ %2390, %2386 ]
  %2394 = phi float [ %2385, %2383 ], [ %2391, %2386 ]
  %2395 = fmul float %2379, %2393
  %2396 = fmul float %2379, %2394
  %2397 = call float @dx.op.unary.f32(i32 21, float %2395), !dx.precise !23
  %2398 = call float @dx.op.unary.f32(i32 21, float %2396), !dx.precise !23
  %2399 = fmul float %2326, %2397
  %2400 = fadd float %2338, %2399
  %2401 = fmul float %2339, %2398
  %2402 = fadd float %2400, %2401
  %2403 = fcmp ogt float %2402, 0x3BC79CA100000000
  br i1 %2403, label %2404, label %2421, !dx.controlflow.hints !33
; <label>:2404
  %2405 = fdiv float %2371, %2402
  %2406 = fmul float %2320, %2397
  %2407 = fmul float %2321, %2397
  %2408 = fmul float %2322, %2397
  %2409 = fadd float %2330, %2406
  %2410 = fadd float %2331, %2407
  %2411 = fadd float %2332, %2408
  %2412 = fmul float %2333, %2398
  %2413 = fmul float %2334, %2398
  %2414 = fmul float %2335, %2398
  %2415 = fadd float %2409, %2412
  %2416 = fadd float %2410, %2413
  %2417 = fadd float %2411, %2414
  %2418 = fmul float %2415, %2405
  %2419 = fmul float %2416, %2405
  %2420 = fmul float %2417, %2405
  br label %2477
; <label>:2421
  %2422 = fcmp ogt float %2338, 0.000000e+00
  br i1 %2422, label %2423, label %2425
; <label>:2423
  %2424 = call float @dx.op.unary.f32(i32 23, float %2338), !dx.precise !23
  br label %2425
; <label>:2425
  %2426 = phi float [ %2424, %2423 ], [ 0xC7EFFFFFE0000000, %2421 ]
  %2427 = call float @dx.op.unary.f32(i32 23, float %2326), !dx.precise !23
  %2428 = fcmp ogt float %2339, 0.000000e+00
  br i1 %2428, label %2429, label %2431
; <label>:2429
  %2430 = call float @dx.op.unary.f32(i32 23, float %2339), !dx.precise !23
  br label %2431
; <label>:2431
  %2432 = phi float [ %2430, %2429 ], [ 0xC7EFFFFFE0000000, %2425 ]
  %2433 = fadd float %2426, 0.000000e+00
  %2434 = fadd float %2395, %2427
  %2435 = fadd float %2396, %2432
  %2436 = call float @dx.op.binary.f32(i32 35, float %2434, float %2435), !dx.precise !23
  %2437 = call float @dx.op.binary.f32(i32 35, float %2433, float %2436), !dx.precise !23
  %2438 = fsub float %2433, %2437
  %2439 = fsub float %2434, %2437
  %2440 = fsub float %2435, %2437
  %2441 = call float @dx.op.unary.f32(i32 21, float %2438), !dx.precise !23
  %2442 = call float @dx.op.unary.f32(i32 21, float %2439), !dx.precise !23
  %2443 = call float @dx.op.unary.f32(i32 21, float %2440), !dx.precise !23
  %2444 = fadd float %2441, %2442
  %2445 = fadd float %2444, %2443
  %2446 = call float @dx.op.binary.f32(i32 36, float %2363, float 0.000000e+00), !dx.precise !23
  %2447 = call float @dx.op.unary.f32(i32 23, float %2367), !dx.precise !23
  %2448 = fsub float %2446, %2447
  %2449 = fadd float %2448, 0.000000e+00
  %2450 = fadd float %2395, %2448
  %2451 = fadd float %2396, %2448
  %2452 = fsub float %2449, %2437
  %2453 = fsub float %2450, %2437
  %2454 = fsub float %2451, %2437
  %2455 = call float @dx.op.unary.f32(i32 23, float %2445), !dx.precise !23
  %2456 = fsub float %2452, %2455
  %2457 = fsub float %2453, %2455
  %2458 = fsub float %2454, %2455
  %2459 = call float @dx.op.unary.f32(i32 21, float %2456), !dx.precise !23
  %2460 = call float @dx.op.unary.f32(i32 21, float %2457), !dx.precise !23
  %2461 = call float @dx.op.unary.f32(i32 21, float %2458), !dx.precise !23
  %2462 = fmul float %2330, %2459
  %2463 = fmul float %2331, %2459
  %2464 = fmul float %2332, %2459
  %2465 = fmul float %2320, %2460
  %2466 = fmul float %2321, %2460
  %2467 = fmul float %2322, %2460
  %2468 = fadd float %2462, %2465
  %2469 = fadd float %2463, %2466
  %2470 = fadd float %2464, %2467
  %2471 = fmul float %2333, %2461
  %2472 = fmul float %2334, %2461
  %2473 = fmul float %2335, %2461
  %2474 = fadd float %2468, %2471
  %2475 = fadd float %2469, %2472
  %2476 = fadd float %2470, %2473
  br label %2477
; <label>:2477
  %2478 = phi float [ %2418, %2404 ], [ %2474, %2431 ]
  %2479 = phi float [ %2419, %2404 ], [ %2475, %2431 ]
  %2480 = phi float [ %2420, %2404 ], [ %2476, %2431 ]
  %2481 = call float @dx.op.binary.f32(i32 35, float %2479, float %2480), !dx.precise !23
  %2482 = call float @dx.op.binary.f32(i32 35, float %2478, float %2481), !dx.precise !23
  %2483 = fsub float %2482, %2371
  %2484 = fcmp ogt float %2483, 0.000000e+00
  br i1 %2484, label %2485, label %2690, !dx.controlflow.hints !34
; <label>:2485
  %2486 = fsub float 1.000000e+00, %2371
  %2487 = call float @dx.op.binary.f32(i32 35, float %2486, float 0.000000e+00), !dx.precise !23
  %2488 = fcmp ogt float %2487, 0.000000e+00
  br i1 %2488, label %2489, label %2499
; <label>:2489
  %2490 = call float @dx.op.binary.f32(i32 35, float %2483, float %2487), !dx.precise !23
  %2491 = fdiv float %2483, %2490
  %2492 = fdiv float %2487, %2490
  %2493 = fmul float %2487, %2491
  %2494 = fmul float %2491, %2491
  %2495 = fmul float %2492, %2492
  %2496 = fadd float %2494, %2495
  %2497 = call float @dx.op.unary.f32(i32 25, float %2496), !dx.precise !23
  %2498 = fmul float %2493, %2497
  br label %2499
; <label>:2499
  %2500 = phi float [ %2498, %2489 ], [ 0.000000e+00, %2485 ]
  %2501 = call float @dx.op.binary.f32(i32 35, float %2371, float 0x380B38FB80000000), !dx.precise !23
  %2502 = fdiv float 1.000000e+00, %2501
  %2503 = fmul float %2500, %2502
  %2504 = fadd float %2503, 1.000000e+00
  %2505 = fmul float %2371, 0x3F1A36E2E0000000
  %2506 = fcmp ogt float %2483, %2505
  %2507 = fcmp ogt float %2371, 0x3D71979980000000
  %2508 = and i1 %2507, %2506
  br i1 %2508, label %2509, label %2518
; <label>:2509
  %2510 = call float @dx.op.binary.f32(i32 35, float %2504, float 0x3D71979980000000), !dx.precise !23
  %2511 = call float @dx.op.unary.f32(i32 23, float %2510), !dx.precise !23
  %2512 = fmul float %2482, %2502
  %2513 = call float @dx.op.unary.f32(i32 23, float %2512), !dx.precise !23
  %2514 = call float @dx.op.binary.f32(i32 35, float %2513, float 0x3E7AD7F2A0000000), !dx.precise !23
  %2515 = fdiv float %2511, %2514
  %2516 = call float @dx.op.binary.f32(i32 35, float %2515, float 0.000000e+00), !dx.precise !23
  %2517 = call float @dx.op.binary.f32(i32 36, float %2516, float 1.000000e+00), !dx.precise !23
  br label %2521
; <label>:2518
  %2519 = fdiv float %2500, %2483
  %2520 = call float @dx.op.unary.f32(i32 7, float %2519), !dx.precise !23
  br label %2521
; <label>:2521
  %2522 = phi float [ %2517, %2509 ], [ %2520, %2518 ]
  %2523 = fmul float %2395, %2522
  %2524 = fmul float %2396, %2522
  %2525 = call float @dx.op.unary.f32(i32 21, float %2523), !dx.precise !23
  %2526 = call float @dx.op.unary.f32(i32 21, float %2524), !dx.precise !23
  %2527 = fmul float %2326, %2525
  %2528 = fadd float %2338, %2527
  %2529 = fmul float %2339, %2526
  %2530 = fadd float %2528, %2529
  %2531 = fcmp ogt float %2530, 0x3BC79CA100000000
  br i1 %2531, label %2532, label %2603, !dx.controlflow.hints !35
; <label>:2532
  %2533 = fmul float %2320, %2525
  %2534 = fmul float %2321, %2525
  %2535 = fmul float %2322, %2525
  %2536 = fadd float %2330, %2533
  %2537 = fadd float %2331, %2534
  %2538 = fadd float %2332, %2535
  %2539 = fmul float %2333, %2526
  %2540 = fmul float %2334, %2526
  %2541 = fmul float %2335, %2526
  %2542 = fadd float %2536, %2539
  %2543 = fadd float %2537, %2540
  %2544 = fadd float %2538, %2541
  %2545 = fmul float %2504, %2530
  %2546 = fsub float %2542, %2545
  %2547 = fsub float %2543, %2545
  %2548 = fsub float %2544, %2545
  %2549 = fcmp ogt float %2547, %2546
  %2550 = select i1 %2549, float %2547, float %2546
  %2551 = select i1 %2549, float %2321, float %2320
  %2552 = select i1 %2549, float %2334, float %2333
  %2553 = fcmp ogt float %2548, %2550
  %2554 = select i1 %2553, float %2548, float %2550
  %2555 = select i1 %2553, float %2322, float %2551
  %2556 = select i1 %2553, float %2335, float %2552
  %2557 = fmul float %2326, %2504
  %2558 = fsub float %2555, %2557
  %2559 = fmul float %2339, %2504
  %2560 = fsub float %2556, %2559
  %2561 = fmul float %2395, %2525
  %2562 = fmul float %2396, %2526
  %2563 = fmul float %2561, %2558
  %2564 = fmul float %2562, %2560
  %2565 = fadd float %2563, %2564
  %2566 = fmul float %2395, %2561
  %2567 = fmul float %2566, %2558
  %2568 = fmul float %2396, %2562
  %2569 = fmul float %2568, %2560
  %2570 = fadd float %2567, %2569
  %2571 = fcmp ogt float %2565, 0.000000e+00
  br i1 %2571, label %2572, label %2603
; <label>:2572
  %2573 = fmul float %2565, %2565
  %2574 = fmul float %2554, 2.000000e+00
  %2575 = fmul float %2574, %2570
  %2576 = fsub float %2573, %2575
  %2577 = fcmp ult float %2576, 0.000000e+00
  br i1 %2577, label %2596, label %2578
; <label>:2578
  %2579 = call float @dx.op.unary.f32(i32 24, float %2576), !dx.precise !23
  %2580 = fadd float %2565, %2579
  %2581 = fcmp ogt float %2554, 0.000000e+00
  %2582 = fcmp olt float %2570, 0.000000e+00
  %2583 = and i1 %2581, %2582
  br i1 %2583, label %2584, label %2589
; <label>:2584
  %2585 = fmul float %2565, 2.000000e+00
  %2586 = call float @dx.op.binary.f32(i32 35, float %2579, float 0x39B4484C00000000), !dx.precise !23
  %2587 = fdiv float %2585, %2586
  %2588 = call float @dx.op.unary.f32(i32 7, float %2587), !dx.precise !23
  br label %2589
; <label>:2589
  %2590 = phi float [ %2588, %2584 ], [ 1.000000e+00, %2578 ]
  %2591 = fcmp ogt float %2580, 0x39B4484C00000000
  br i1 %2591, label %2592, label %2599
; <label>:2592
  %2593 = fmul float %2554, 0x4007154760000000
  %2594 = fmul float %2593, %2590
  %2595 = fdiv float %2594, %2580
  br label %2599
; <label>:2596
  %2597 = fmul float %2565, 0x3FF7154760000000
  %2598 = fdiv float %2597, %2570
  br label %2599
; <label>:2599
  %2600 = phi float [ %2598, %2596 ], [ %2595, %2592 ], [ 0.000000e+00, %2589 ]
  %2601 = fsub float %2522, %2600
  %2602 = call float @dx.op.unary.f32(i32 7, float %2601), !dx.precise !23
  br label %2603
; <label>:2603
  %2604 = phi float [ %2602, %2599 ], [ %2522, %2532 ], [ %2522, %2521 ]
  %2605 = fadd float %2604, -1.000000e+00
  %2606 = fadd float %2605, 1.000000e+00
  %2607 = fmul float %2395, %2606
  %2608 = fmul float %2396, %2606
  %2609 = call float @dx.op.unary.f32(i32 21, float %2607), !dx.precise !23
  %2610 = call float @dx.op.unary.f32(i32 21, float %2608), !dx.precise !23
  %2611 = fmul float %2326, %2609
  %2612 = fadd float %2338, %2611
  %2613 = fmul float %2339, %2610
  %2614 = fadd float %2612, %2613
  %2615 = fcmp ogt float %2614, 0x3BC79CA100000000
  br i1 %2615, label %2616, label %2633, !dx.controlflow.hints !36
; <label>:2616
  %2617 = fdiv float %2371, %2614
  %2618 = fmul float %2320, %2609
  %2619 = fmul float %2321, %2609
  %2620 = fmul float %2322, %2609
  %2621 = fadd float %2330, %2618
  %2622 = fadd float %2331, %2619
  %2623 = fadd float %2332, %2620
  %2624 = fmul float %2333, %2610
  %2625 = fmul float %2334, %2610
  %2626 = fmul float %2335, %2610
  %2627 = fadd float %2621, %2624
  %2628 = fadd float %2622, %2625
  %2629 = fadd float %2623, %2626
  %2630 = fmul float %2627, %2617
  %2631 = fmul float %2628, %2617
  %2632 = fmul float %2629, %2617
  br label %2690
; <label>:2633
  %2634 = fcmp ogt float %2338, 0.000000e+00
  br i1 %2634, label %2635, label %2637
; <label>:2635
  %2636 = call float @dx.op.unary.f32(i32 23, float %2338), !dx.precise !23
  br label %2637
; <label>:2637
  %2638 = phi float [ %2636, %2635 ], [ 0xC7EFFFFFE0000000, %2633 ]
  %2639 = call float @dx.op.unary.f32(i32 23, float %2326), !dx.precise !23
  %2640 = fcmp ogt float %2339, 0.000000e+00
  br i1 %2640, label %2641, label %2643
; <label>:2641
  %2642 = call float @dx.op.unary.f32(i32 23, float %2339), !dx.precise !23
  br label %2643
; <label>:2643
  %2644 = phi float [ %2642, %2641 ], [ 0xC7EFFFFFE0000000, %2637 ]
  %2645 = fmul float %2606, 0.000000e+00
  %2646 = fadd float %2645, %2638
  %2647 = fadd float %2607, %2639
  %2648 = fadd float %2608, %2644
  %2649 = call float @dx.op.binary.f32(i32 35, float %2647, float %2648), !dx.precise !23
  %2650 = call float @dx.op.binary.f32(i32 35, float %2646, float %2649), !dx.precise !23
  %2651 = fsub float %2646, %2650
  %2652 = fsub float %2647, %2650
  %2653 = fsub float %2648, %2650
  %2654 = call float @dx.op.unary.f32(i32 21, float %2651), !dx.precise !23
  %2655 = call float @dx.op.unary.f32(i32 21, float %2652), !dx.precise !23
  %2656 = call float @dx.op.unary.f32(i32 21, float %2653), !dx.precise !23
  %2657 = fadd float %2654, %2655
  %2658 = fadd float %2657, %2656
  %2659 = call float @dx.op.binary.f32(i32 36, float %2363, float 0.000000e+00), !dx.precise !23
  %2660 = call float @dx.op.unary.f32(i32 23, float %2367), !dx.precise !23
  %2661 = fsub float %2659, %2660
  %2662 = fadd float %2645, %2661
  %2663 = fadd float %2607, %2661
  %2664 = fadd float %2608, %2661
  %2665 = fsub float %2662, %2650
  %2666 = fsub float %2663, %2650
  %2667 = fsub float %2664, %2650
  %2668 = call float @dx.op.unary.f32(i32 23, float %2658), !dx.precise !23
  %2669 = fsub float %2665, %2668
  %2670 = fsub float %2666, %2668
  %2671 = fsub float %2667, %2668
  %2672 = call float @dx.op.unary.f32(i32 21, float %2669), !dx.precise !23
  %2673 = call float @dx.op.unary.f32(i32 21, float %2670), !dx.precise !23
  %2674 = call float @dx.op.unary.f32(i32 21, float %2671), !dx.precise !23
  %2675 = fmul float %2330, %2672
  %2676 = fmul float %2331, %2672
  %2677 = fmul float %2332, %2672
  %2678 = fmul float %2320, %2673
  %2679 = fmul float %2321, %2673
  %2680 = fmul float %2322, %2673
  %2681 = fadd float %2675, %2678
  %2682 = fadd float %2676, %2679
  %2683 = fadd float %2677, %2680
  %2684 = fmul float %2333, %2674
  %2685 = fmul float %2334, %2674
  %2686 = fmul float %2335, %2674
  %2687 = fadd float %2681, %2684
  %2688 = fadd float %2682, %2685
  %2689 = fadd float %2683, %2686
  br label %2690
; <label>:2690
  %2691 = phi float [ %2630, %2616 ], [ %2687, %2643 ], [ %2478, %2477 ]
  %2692 = phi float [ %2631, %2616 ], [ %2688, %2643 ], [ %2479, %2477 ]
  %2693 = phi float [ %2632, %2616 ], [ %2689, %2643 ], [ %2480, %2477 ]
  %2694 = call float @dx.op.unary.f32(i32 7, float %2691), !dx.precise !23
  %2695 = call float @dx.op.unary.f32(i32 7, float %2692), !dx.precise !23
  %2696 = call float @dx.op.unary.f32(i32 7, float %2693), !dx.precise !23
  %2697 = fmul float %2694, 0x3FFA915F00000000
  %2698 = call float @dx.op.tertiary.f32(i32 46, float 0xBFE2CDF4C0000000, float %2695, float %2697), !dx.precise !23
  %2699 = call float @dx.op.tertiary.f32(i32 46, float 0xBFB2A64B00000000, float %2696, float %2698), !dx.precise !23
  %2700 = fmul float %2694, 0xBFBFE28B00000000
  %2701 = call float @dx.op.tertiary.f32(i32 46, float 0x3FF2205BA0000000, float %2695, float %2700), !dx.precise !23
  %2702 = call float @dx.op.tertiary.f32(i32 46, float 0xBF81198080000000, float %2696, float %2701), !dx.precise !23
  %2703 = fmul float %2694, 0xBF92961CC0000000
  %2704 = call float @dx.op.tertiary.f32(i32 46, float 0xBFB9BF89C0000000, float %2695, float %2703), !dx.precise !23
  %2705 = call float @dx.op.tertiary.f32(i32 46, float 0x3FF1E65140000000, float %2696, float %2704), !dx.precise !23
  %2706 = fmul float %2106, %2699
  %2707 = fmul float %2106, %2702
  %2708 = fmul float %2106, %2705
  br label %2709
; <label>:2709
  %2710 = phi float [ %2376, %2375 ], [ %2706, %2690 ], [ 0.000000e+00, %2268 ]
  %2711 = phi float [ %2376, %2375 ], [ %2707, %2690 ], [ 0.000000e+00, %2268 ]
  %2712 = phi float [ %2376, %2375 ], [ %2708, %2690 ], [ 0.000000e+00, %2268 ]
  %2713 = fmul float %2710, 4.800000e+01
  %2714 = fmul float %2711, 4.800000e+01
  %2715 = fmul float %2712, 4.800000e+01
  %2716 = fmul float %2713, 0x3FE39E7E60000000
  %2717 = call float @dx.op.tertiary.f32(i32 46, float 0x3FD5BABF40000000, float %2714, float %2716), !dx.precise !23
  %2718 = call float @dx.op.tertiary.f32(i32 46, float 0x3FA8421D80000000, float %2715, float %2717), !dx.precise !23
  %2719 = fmul float %2713, 0x3FB1F83740000000
  %2720 = call float @dx.op.tertiary.f32(i32 46, float 0x3FED52C560000000, float %2714, float %2719), !dx.precise !23
  %2721 = call float @dx.op.tertiary.f32(i32 46, float 0x3F8B8CF180000000, float %2715, float %2720), !dx.precise !23
  %2722 = fmul float %2713, 0x3F951C4100000000
  %2723 = call float @dx.op.tertiary.f32(i32 46, float 0x3FBC0CC3E0000000, float %2714, float %2722), !dx.precise !23
  %2724 = call float @dx.op.tertiary.f32(i32 46, float 0x3FEBD58560000000, float %2715, float %2723), !dx.precise !23
  %2725 = fcmp ogt float %232, 0.000000e+00
  br i1 %2725, label %2726, label %2927
; <label>:2726
  %2727 = fmul float %2718, 0x3FE532D320000000
  %2728 = call float @dx.op.tertiary.f32(i32 46, float 0x3FC1270CC0000000, float %2721, float %2727), !dx.precise !23
  %2729 = call float @dx.op.tertiary.f32(i32 46, float 0x3FC3FDF540000000, float %2724, float %2728), !dx.precise !23
  %2730 = fmul float %2718, 0x3FD16C3200000000
  %2731 = call float @dx.op.tertiary.f32(i32 46, float 0x3FE59213E0000000, float %2721, float %2730), !dx.precise !23
  %2732 = call float @dx.op.tertiary.f32(i32 46, float 0x3FAB7D3140000000, float %2724, float %2731), !dx.precise !23
  %2733 = fmul float %2718, 0xBF76D571A0000000
  %2734 = call float @dx.op.tertiary.f32(i32 46, float 0x3F70A1FCE0000000, float %2721, float %2733), !dx.precise !23
  %2735 = call float @dx.op.tertiary.f32(i32 46, float 0x3FF02A5960000000, float %2724, float %2734), !dx.precise !23
  %2736 = fmul float %2729, 0x3FFB776740000000
  %2737 = call float @dx.op.tertiary.f32(i32 46, float 0xBFD6C34F60000000, float %2732, float %2736), !dx.precise !23
  %2738 = call float @dx.op.tertiary.f32(i32 46, float 0xBFD0372740000000, float %2735, float %2737), !dx.precise !23
  %2739 = fmul float %2729, 0xBFE5557A60000000
  %2740 = call float @dx.op.tertiary.f32(i32 46, float 0x3FF9DD1B60000000, float %2732, float %2739), !dx.precise !23
  %2741 = call float @dx.op.tertiary.f32(i32 46, float 0x3F9025A140000000, float %2735, float %2740), !dx.precise !23
  %2742 = fmul float %2729, 0x3F92102EC0000000
  %2743 = call float @dx.op.tertiary.f32(i32 46, float 0xBFA5E607A0000000, float %2732, float %2742), !dx.precise !23
  %2744 = call float @dx.op.tertiary.f32(i32 46, float 0x3FEE25B580000000, float %2735, float %2743), !dx.precise !23
  %2745 = fmul float %2738, 0x3FDA600000000000
  %2746 = call float @dx.op.tertiary.f32(i32 46, float 0x3FE0C40000000000, float %2741, float %2745), !dx.precise !23
  %2747 = call float @dx.op.tertiary.f32(i32 46, float 0x3FB0600000000000, float %2744, float %2746), !dx.precise !23
  %2748 = fmul float %2738, 0x3FC5580000000000
  %2749 = call float @dx.op.tertiary.f32(i32 46, float 0x3FE70E0000000000, float %2741, float %2748), !dx.precise !23
  %2750 = call float @dx.op.tertiary.f32(i32 46, float 0x3FBCE00000000000, float %2744, float %2749), !dx.precise !23
  %2751 = fmul float %2738, 0x3F98C00000000000
  %2752 = call float @dx.op.tertiary.f32(i32 46, float 0x3FB3500000000000, float %2741, float %2751), !dx.precise !23
  %2753 = call float @dx.op.tertiary.f32(i32 46, float 0x3FECD00000000000, float %2744, float %2752), !dx.precise !23
  %2754 = fmul float %2747, 0x4000AAAAA0000000
  %2755 = fmul float %2750, 0x4000AAAAA0000000
  %2756 = fmul float %2753, 0x4000AAAAA0000000
  %2757 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %2754), !dx.precise !23
  %2758 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %2755), !dx.precise !23
  %2759 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %2756), !dx.precise !23
  %2760 = call float @dx.op.binary.f32(i32 35, float %2757, float 0.000000e+00), !dx.precise !23
  %2761 = call float @dx.op.binary.f32(i32 35, float %2758, float 0.000000e+00), !dx.precise !23
  %2762 = call float @dx.op.binary.f32(i32 35, float %2759, float 0.000000e+00), !dx.precise !23
  %2763 = fmul float %2760, 0x3F1A36E2E0000000
  %2764 = fmul float %2761, 0x3F1A36E2E0000000
  %2765 = fmul float %2762, 0x3F1A36E2E0000000
  %2766 = call float @dx.op.unary.f32(i32 23, float %2763), !dx.precise !23
  %2767 = call float @dx.op.unary.f32(i32 23, float %2764), !dx.precise !23
  %2768 = call float @dx.op.unary.f32(i32 23, float %2765), !dx.precise !23
  %2769 = fmul float %2766, 0x3FC4640000000000
  %2770 = fmul float %2767, 0x3FC4640000000000
  %2771 = fmul float %2768, 0x3FC4640000000000
  %2772 = call float @dx.op.unary.f32(i32 21, float %2769), !dx.precise !23
  %2773 = call float @dx.op.unary.f32(i32 21, float %2770), !dx.precise !23
  %2774 = call float @dx.op.unary.f32(i32 21, float %2771), !dx.precise !23
  %2775 = fmul float %2772, 0x4032DA0000000000
  %2776 = fmul float %2773, 0x4032DA0000000000
  %2777 = fmul float %2774, 0x4032DA0000000000
  %2778 = fadd float %2775, 8.359375e-01
  %2779 = fadd float %2776, 8.359375e-01
  %2780 = fadd float %2777, 8.359375e-01
  %2781 = fmul float %2772, 1.868750e+01
  %2782 = fmul float %2773, 1.868750e+01
  %2783 = fmul float %2774, 1.868750e+01
  %2784 = fadd float %2781, 1.000000e+00
  %2785 = fadd float %2782, 1.000000e+00
  %2786 = fadd float %2783, 1.000000e+00
  %2787 = fdiv float %2778, %2784
  %2788 = fdiv float %2779, %2785
  %2789 = fdiv float %2780, %2786
  %2790 = call float @dx.op.unary.f32(i32 23, float %2787), !dx.precise !23
  %2791 = call float @dx.op.unary.f32(i32 23, float %2788), !dx.precise !23
  %2792 = call float @dx.op.unary.f32(i32 23, float %2789), !dx.precise !23
  %2793 = fmul float %2790, 7.884375e+01
  %2794 = fmul float %2791, 7.884375e+01
  %2795 = fmul float %2792, 7.884375e+01
  %2796 = call float @dx.op.unary.f32(i32 21, float %2793), !dx.precise !23
  %2797 = call float @dx.op.unary.f32(i32 21, float %2794), !dx.precise !23
  %2798 = call float @dx.op.unary.f32(i32 21, float %2795), !dx.precise !23
  %2799 = fmul float %2796, 5.000000e-01
  %2800 = call float @dx.op.tertiary.f32(i32 46, float 5.000000e-01, float %2797, float %2799), !dx.precise !23
  %2801 = call float @dx.op.tertiary.f32(i32 46, float 0.000000e+00, float %2798, float %2800), !dx.precise !23
  %2802 = fmul float %2796, 0x3FF9D20000000000
  %2803 = call float @dx.op.tertiary.f32(i32 46, float 0xC00A968000000000, float %2797, float %2802), !dx.precise !23
  %2804 = call float @dx.op.tertiary.f32(i32 46, float 0x3FFB5B0000000000, float %2798, float %2803), !dx.precise !23
  %2805 = fmul float %2796, 0x4011834000000000
  %2806 = call float @dx.op.tertiary.f32(i32 46, float 0xC010FB8000000000, float %2797, float %2805), !dx.precise !23
  %2807 = call float @dx.op.tertiary.f32(i32 46, float 0xBFC0F80000000000, float %2798, float %2806), !dx.precise !23
  %2808 = call float @dx.op.dot3.f32(i32 55, float %2718, float %2721, float %2724, float 0x3FD16C3200000000, float 0x3FE59213E0000000, float 0x3FAB7D3140000000), !dx.precise !23
  %2809 = call float @dx.op.binary.f32(i32 35, float 0x3E45798EE0000000, float %2808), !dx.precise !23
  %2810 = fdiv float %2809, 0x4013333340000000
  %2811 = call float @dx.op.unary.f32(i32 23, float %2810), !dx.precise !23
  %2812 = fsub float %242, %241
  %2813 = fsub float %2811, %241
  %2814 = fdiv float %2813, %2812
  %2815 = call float @dx.op.unary.f32(i32 7, float %2814), !dx.precise !23
  %2816 = fmul float %2815, 2.000000e+00
  %2817 = fsub float 3.000000e+00, %2816
  %2818 = fmul float %2815, %2817
  %2819 = fmul float %2815, %2818
  %2820 = fsub float %247, %246
  %2821 = fsub float %2811, %246
  %2822 = fdiv float %2821, %2820
  %2823 = call float @dx.op.unary.f32(i32 7, float %2822), !dx.precise !23
  %2824 = fmul float %2823, 2.000000e+00
  %2825 = fsub float 3.000000e+00, %2824
  %2826 = fmul float %2823, %2825
  %2827 = fmul float %2823, %2826
  %2828 = fsub float 1.000000e+00, %2827
  %2829 = fmul float %2819, %2828
  %2830 = fmul float %250, 0x3FD32E4120000000
  %2831 = fmul float %2804, %2804
  %2832 = fmul float %2807, %2807
  %2833 = fadd float %2831, %2832
  %2834 = call float @dx.op.unary.f32(i32 24, float %2833), !dx.precise !23
  %2835 = call float @dx.op.binary.f32(i32 35, float %2801, float %2830), !dx.precise !23
  %2836 = call float @dx.op.binary.f32(i32 35, float %2835, float 0x3F1A36E2E0000000), !dx.precise !23
  %2837 = fdiv float %2834, %2836
  %2838 = fsub float %237, %236
  %2839 = fsub float %2837, %236
  %2840 = fdiv float %2839, %2838
  %2841 = call float @dx.op.unary.f32(i32 7, float %2840), !dx.precise !23
  %2842 = fmul float %2841, 2.000000e+00
  %2843 = fsub float 3.000000e+00, %2842
  %2844 = fmul float %2841, %2843
  %2845 = fmul float %2841, %2844
  %2846 = fsub float 1.000000e+00, %2845
  %2847 = fmul float %232, %2829
  %2848 = fmul float %2847, %2846
  %2849 = fadd float %2848, 1.000000e+00
  %2850 = fmul float %2804, %2849
  %2851 = fmul float %2807, %2849
  %2852 = call float @dx.op.tertiary.f32(i32 46, float 0x3F81A19D60000000, float %2850, float %2801), !dx.precise !23
  %2853 = call float @dx.op.tertiary.f32(i32 46, float 0x3FBC6C7000000000, float %2851, float %2852), !dx.precise !23
  %2854 = call float @dx.op.tertiary.f32(i32 46, float 0xBF81A19D60000000, float %2850, float %2801), !dx.precise !23
  %2855 = call float @dx.op.tertiary.f32(i32 46, float 0xBFBC6C7000000000, float %2851, float %2854), !dx.precise !23
  %2856 = call float @dx.op.tertiary.f32(i32 46, float 0x3FE1EBC6E0000000, float %2850, float %2801), !dx.precise !23
  %2857 = call float @dx.op.tertiary.f32(i32 46, float 0xBFD48527E0000000, float %2851, float %2856), !dx.precise !23
  %2858 = call float @dx.op.unary.f32(i32 7, float %2853), !dx.precise !23
  %2859 = call float @dx.op.unary.f32(i32 7, float %2855), !dx.precise !23
  %2860 = call float @dx.op.unary.f32(i32 7, float %2857), !dx.precise !23
  %2861 = call float @dx.op.unary.f32(i32 23, float %2858), !dx.precise !23
  %2862 = call float @dx.op.unary.f32(i32 23, float %2859), !dx.precise !23
  %2863 = call float @dx.op.unary.f32(i32 23, float %2860), !dx.precise !23
  %2864 = fmul float %2861, 0x3F89F9B580000000
  %2865 = fmul float %2862, 0x3F89F9B580000000
  %2866 = fmul float %2863, 0x3F89F9B580000000
  %2867 = call float @dx.op.unary.f32(i32 21, float %2864), !dx.precise !23
  %2868 = call float @dx.op.unary.f32(i32 21, float %2865), !dx.precise !23
  %2869 = call float @dx.op.unary.f32(i32 21, float %2866), !dx.precise !23
  %2870 = fadd float %2867, -8.359375e-01
  %2871 = fadd float %2868, -8.359375e-01
  %2872 = fadd float %2869, -8.359375e-01
  %2873 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %2870), !dx.precise !23
  %2874 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %2871), !dx.precise !23
  %2875 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %2872), !dx.precise !23
  %2876 = fmul float %2867, 1.868750e+01
  %2877 = fmul float %2868, 1.868750e+01
  %2878 = fmul float %2869, 1.868750e+01
  %2879 = fsub float 0x4032DA0000000000, %2876
  %2880 = fsub float 0x4032DA0000000000, %2877
  %2881 = fsub float 0x4032DA0000000000, %2878
  %2882 = fdiv float %2873, %2879
  %2883 = fdiv float %2874, %2880
  %2884 = fdiv float %2875, %2881
  %2885 = call float @dx.op.unary.f32(i32 23, float %2882), !dx.precise !23
  %2886 = call float @dx.op.unary.f32(i32 23, float %2883), !dx.precise !23
  %2887 = call float @dx.op.unary.f32(i32 23, float %2884), !dx.precise !23
  %2888 = fmul float %2885, 0x40191C0D60000000
  %2889 = fmul float %2886, 0x40191C0D60000000
  %2890 = fmul float %2887, 0x40191C0D60000000
  %2891 = call float @dx.op.unary.f32(i32 21, float %2888), !dx.precise !23
  %2892 = call float @dx.op.unary.f32(i32 21, float %2889), !dx.precise !23
  %2893 = call float @dx.op.unary.f32(i32 21, float %2890), !dx.precise !23
  %2894 = fmul float %2891, 1.000000e+04
  %2895 = fmul float %2892, 1.000000e+04
  %2896 = fmul float %2893, 1.000000e+04
  %2897 = fmul float %2894, 0x400B7E2BA0000000
  %2898 = call float @dx.op.tertiary.f32(i32 46, float 0xC0040D36C0000000, float %2895, float %2897), !dx.precise !23
  %2899 = call float @dx.op.tertiary.f32(i32 46, float 0x3FB1E163C0000000, float %2896, float %2898), !dx.precise !23
  %2900 = fmul float %2894, 0xBFE9529260000000
  %2901 = call float @dx.op.tertiary.f32(i32 46, float 0x3FFFBCD3E0000000, float %2895, float %2900), !dx.precise !23
  %2902 = call float @dx.op.tertiary.f32(i32 46, float 0xBFC89C5520000000, float %2896, float %2901), !dx.precise !23
  %2903 = fmul float %2894, 0xBF9A929C40000000
  %2904 = call float @dx.op.tertiary.f32(i32 46, float 0xBFB95268C0000000, float %2895, float %2903), !dx.precise !23
  %2905 = call float @dx.op.tertiary.f32(i32 46, float 0x3FF1FF7100000000, float %2896, float %2904), !dx.precise !23
  %2906 = fmul float %2899, 0x3FE461F5E0000000
  %2907 = call float @dx.op.tertiary.f32(i32 46, float 0x3FC282CE80000000, float %2902, float %2906), !dx.precise !23
  %2908 = call float @dx.op.tertiary.f32(i32 46, float 0x3FC59DE440000000, float %2905, float %2907), !dx.precise !23
  %2909 = fmul float %2899, 0x3FD0D01480000000
  %2910 = call float @dx.op.tertiary.f32(i32 46, float 0x3FE5B22900000000, float %2902, float %2909), !dx.precise !23
  %2911 = call float @dx.op.tertiary.f32(i32 46, float 0x3FAE5CCB60000000, float %2905, float %2910), !dx.precise !23
  %2912 = fmul float %2899, 0.000000e+00
  %2913 = call float @dx.op.tertiary.f32(i32 46, float 0x3F9CBF1680000000, float %2902, float %2912), !dx.precise !23
  %2914 = call float @dx.op.tertiary.f32(i32 46, float 0x3FF0F9CB80000000, float %2905, float %2913), !dx.precise !23
  %2915 = fmul float %2908, 0x3FFA41A1C0000000
  %2916 = call float @dx.op.tertiary.f32(i32 46, float 0xBFD4C993C0000000, float %2911, float %2915), !dx.precise !23
  %2917 = call float @dx.op.tertiary.f32(i32 46, float 0xBFCE432A20000000, float %2914, float %2916), !dx.precise !23
  %2918 = fmul float %2908, 0xBFE53CB9E0000000
  %2919 = call float @dx.op.tertiary.f32(i32 46, float 0x3FF9D86600000000, float %2911, float %2918), !dx.precise !23
  %2920 = call float @dx.op.tertiary.f32(i32 46, float 0x3F91289380000000, float %2914, float %2919), !dx.precise !23
  %2921 = fmul float %2908, 0x3F8801A600000000
  %2922 = call float @dx.op.tertiary.f32(i32 46, float 0xBF80F76F00000000, float %2911, float %2921), !dx.precise !23
  %2923 = call float @dx.op.tertiary.f32(i32 46, float 0x3FEFA0EE40000000, float %2914, float %2922), !dx.precise !23
  %2924 = fdiv float %2917, 0x4000AAAAA0000000
  %2925 = fdiv float %2920, 0x4000AAAAA0000000
  %2926 = fdiv float %2923, 0x4000AAAAA0000000
  br label %2927
; <label>:2927
  %2928 = phi float [ %2924, %2726 ], [ %2718, %2709 ]
  %2929 = phi float [ %2925, %2726 ], [ %2721, %2709 ]
  %2930 = phi float [ %2926, %2726 ], [ %2724, %2709 ]
  %2931 = fdiv float %2928, 4.800000e+01
  %2932 = fdiv float %2929, 4.800000e+01
  %2933 = fdiv float %2930, 4.800000e+01
  br label %4990
; <label>:2934
  %2935 = fmul float %205, %259
  %2936 = fmul float %206, %259
  %2937 = fmul float %207, %259
  %2938 = icmp eq i32 %36, 4
  %2939 = call float @dx.op.binary.f32(i32 36, float %2935, float %2936), !dx.precise !23
  %2940 = call float @dx.op.binary.f32(i32 36, float %2939, float %2937), !dx.precise !23
  %2941 = call float @dx.op.binary.f32(i32 35, float %2935, float %2936), !dx.precise !23
  %2942 = call float @dx.op.binary.f32(i32 35, float %2941, float %2937), !dx.precise !23
  %2943 = call float @dx.op.binary.f32(i32 35, float %2942, float 0x3DDB7CDFE0000000), !dx.precise !23
  %2944 = call float @dx.op.binary.f32(i32 35, float %2940, float 0x3DDB7CDFE0000000), !dx.precise !23
  %2945 = fsub float %2943, %2944
  %2946 = call float @dx.op.binary.f32(i32 35, float %2942, float 0x3F847AE140000000), !dx.precise !23
  %2947 = fdiv float %2945, %2946
  %2948 = fadd float %2947, 0xBFD99999A0000000
  %2949 = fdiv float %2948, 0x3FC99999A0000000
  %2950 = fmul float %2949, 5.000000e-01
  %2951 = call float @dx.op.unary.f32(i32 6, float %2950), !dx.precise !23
  %2952 = fsub float 1.000000e+00, %2951
  %2953 = call float @dx.op.binary.f32(i32 35, float %2952, float 0.000000e+00), !dx.precise !23
  %2954 = fcmp ogt float %2949, 0.000000e+00
  %2955 = fcmp olt float %2949, 0.000000e+00
  %2956 = zext i1 %2954 to i32
  %2957 = zext i1 %2955 to i32
  %2958 = sub nsw i32 %2956, %2957
  %2959 = sitofp i32 %2958 to float
  %2960 = fmul float %2953, %2953
  %2961 = fsub float 1.000000e+00, %2960
  %2962 = fmul float %2959, %2961
  %2963 = fadd float %2962, 1.000000e+00
  %2964 = fmul float %2963, 5.000000e-01
  %2965 = fmul float %2964, 0x3FA99999A0000000
  %2966 = fsub float %2937, %2936
  %2967 = fmul float %2937, %2966
  %2968 = fsub float %2936, %2935
  %2969 = fmul float %2936, %2968
  %2970 = fadd float %2967, %2969
  %2971 = fsub float %2935, %2937
  %2972 = fmul float %2935, %2971
  %2973 = fadd float %2972, %2970
  %2974 = call float @dx.op.binary.f32(i32 35, float %2973, float 0.000000e+00), !dx.precise !23
  %2975 = call float @dx.op.unary.f32(i32 24, float %2974), !dx.precise !23
  %2976 = fadd float %2937, %2936
  %2977 = fadd float %2935, %2976
  %2978 = fmul float %2975, 1.750000e+00
  %2979 = fadd float %2977, %2978
  %2980 = fdiv float %2979, 3.000000e+00
  %2981 = fcmp ugt float %2980, 0x3FAB4E81C0000000
  br i1 %2981, label %2982, label %2988
; <label>:2982
  %2983 = fcmp ult float %2980, 0x3FC47AE140000000
  br i1 %2983, label %2984, label %2988
; <label>:2984
  %2985 = fdiv float 0x3FB47AE140000000, %2980
  %2986 = fadd float %2985, -5.000000e-01
  %2987 = fmul float %2965, %2986
  br label %2988
; <label>:2988
  %2989 = phi float [ %2987, %2984 ], [ %2965, %2934 ], [ 0.000000e+00, %2982 ]
  %2990 = fmul float %229, %2989
  %2991 = fadd float %2990, 1.000000e+00
  %2992 = fmul float %2935, %2991
  %2993 = fmul float %2936, %2991
  %2994 = fmul float %2937, %2991
  %2995 = fcmp oeq float %2992, %2993
  %2996 = fcmp oeq float %2993, %2994
  %2997 = and i1 %2995, %2996
  br i1 %2997, label %3021, label %2998
; <label>:2998
  %2999 = fmul float %2992, 2.000000e+00
  %3000 = fsub float %2999, %2993
  %3001 = fsub float %3000, %2994
  %3002 = fsub float %2993, %2994
  %3003 = fmul float %3002, 0x3FFBB67AE0000000
  %3004 = fdiv float %3003, %3001
  %3005 = call float @dx.op.unary.f32(i32 17, float %3004), !dx.precise !23
  %3006 = fadd float %3005, 0x400921FB60000000
  %3007 = fadd float %3005, 0xC00921FB60000000
  %3008 = fcmp olt float %3001, 0.000000e+00
  %3009 = fcmp oeq float %3001, 0.000000e+00
  %3010 = fcmp oge float %3003, 0.000000e+00
  %3011 = fcmp olt float %3003, 0.000000e+00
  %3012 = and i1 %3010, %3008
  %3013 = select i1 %3012, float %3006, float %3005
  %3014 = and i1 %3011, %3008
  %3015 = select i1 %3014, float %3007, float %3013
  %3016 = and i1 %3011, %3009
  %3017 = and i1 %3010, %3009
  %3018 = fmul float %3015, 0x404CA5DC00000000
  %3019 = select i1 %3016, float -9.000000e+01, float %3018
  %3020 = select i1 %3017, float 9.000000e+01, float %3019
  br label %3021
; <label>:3021
  %3022 = phi float [ %3020, %2998 ], [ 0.000000e+00, %2988 ]
  %3023 = fcmp olt float %3022, 0.000000e+00
  %3024 = fadd float %3022, 3.600000e+02
  %3025 = select i1 %3023, float %3024, float %3022
  %3026 = call float @dx.op.binary.f32(i32 35, float %3025, float 0.000000e+00), !dx.precise !23
  %3027 = call float @dx.op.binary.f32(i32 36, float %3026, float 3.600000e+02), !dx.precise !23
  %3028 = fcmp olt float %3027, -1.800000e+02
  br i1 %3028, label %3029, label %3031
; <label>:3029
  %3030 = fadd float %3027, 3.600000e+02
  br label %3035
; <label>:3031
  %3032 = fcmp ogt float %3027, 1.800000e+02
  br i1 %3032, label %3033, label %3035
; <label>:3033
  %3034 = fadd float %3027, -3.600000e+02
  br label %3035
; <label>:3035
  %3036 = phi float [ %3030, %3029 ], [ %3034, %3033 ], [ %3027, %3031 ]
  %3037 = fcmp ogt float %3036, -6.750000e+01
  %3038 = fcmp olt float %3036, 6.750000e+01
  %3039 = and i1 %3037, %3038
  br i1 %3039, label %3040, label %3080
; <label>:3040
  %3041 = fadd float %3036, 6.750000e+01
  %3042 = fmul float %3041, 4.000000e+00
  %3043 = fdiv float %3042, 1.350000e+02
  %3044 = fptosi float %3043 to i32
  %3045 = sitofp i32 %3044 to float
  %3046 = fsub float %3043, %3045
  %3047 = fmul float %3046, %3046
  %3048 = fmul float %3046, %3047
  %3049 = icmp eq i32 %3044, 3
  br i1 %3049, label %3050, label %3058
; <label>:3050
  %3051 = fsub float -0.000000e+00, %3048
  %3052 = fdiv float %3051, 6.000000e+00
  %3053 = fmul float %3047, 5.000000e-01
  %3054 = fadd float %3053, %3052
  %3055 = fmul float %3046, 5.000000e-01
  %3056 = fsub float %3054, %3055
  %3057 = fadd float %3056, 0x3FC5555560000000
  br label %3077
; <label>:3058
  %3059 = icmp eq i32 %3044, 2
  br i1 %3059, label %3060, label %3064
; <label>:3060
  %3061 = fmul float %3048, 5.000000e-01
  %3062 = fsub float %3061, %3047
  %3063 = fadd float %3062, 0x3FE5555560000000
  br label %3077
; <label>:3064
  %3065 = icmp eq i32 %3044, 1
  br i1 %3065, label %3066, label %3073
; <label>:3066
  %3067 = fmul float %3048, 5.000000e-01
  %3068 = fmul float %3047, 5.000000e-01
  %3069 = fsub float %3068, %3067
  %3070 = fmul float %3046, 5.000000e-01
  %3071 = fadd float %3070, %3069
  %3072 = fadd float %3071, 0x3FC5555560000000
  br label %3077
; <label>:3073
  %3074 = icmp eq i32 %3044, 0
  %3075 = fdiv float %3048, 6.000000e+00
  %3076 = select i1 %3074, float %3075, float 0.000000e+00
  br label %3077
; <label>:3077
  %3078 = phi float [ %3057, %3050 ], [ %3063, %3060 ], [ %3072, %3066 ], [ %3076, %3073 ]
  %3079 = fmul float %3078, 1.500000e+00
  br label %3080
; <label>:3080
  %3081 = phi float [ %3079, %3077 ], [ 0.000000e+00, %3035 ]
  %3082 = fmul float %2947, %3081
  %3083 = fsub float 0x3F9EB851E0000000, %2992
  %3084 = fmul float %3083, %3082
  %3085 = fmul float %3084, 0x3FC70A3D80000000
  %3086 = fmul float %226, %3085
  %3087 = fadd float %2992, %3086
  %3088 = call float @dx.op.binary.f32(i32 35, float %3087, float 0.000000e+00), !dx.precise !23
  %3089 = call float @dx.op.binary.f32(i32 35, float %2993, float 0.000000e+00), !dx.precise !23
  %3090 = call float @dx.op.binary.f32(i32 35, float %2994, float 0.000000e+00), !dx.precise !23
  %3091 = fmul float %3088, 0x3FF7391880000000
  %3092 = call float @dx.op.tertiary.f32(i32 46, float 0xBFCE45FC00000000, float %3089, float %3091), !dx.precise !23
  %3093 = call float @dx.op.tertiary.f32(i32 46, float 0xBFCB82C780000000, float %3090, float %3092), !dx.precise !23
  %3094 = fmul float %3088, 0xBFB3990600000000
  %3095 = call float @dx.op.tertiary.f32(i32 46, float 0x3FF2D1D640000000, float %3089, float %3094), !dx.precise !23
  %3096 = call float @dx.op.tertiary.f32(i32 46, float 0xBFB9845C60000000, float %3090, float %3095), !dx.precise !23
  %3097 = fmul float %3088, 0x3F81080E80000000
  %3098 = call float @dx.op.tertiary.f32(i32 46, float 0xBF78B57B80000000, float %3089, float %3097), !dx.precise !23
  %3099 = call float @dx.op.tertiary.f32(i32 46, float 0x3FEFED4AC0000000, float %3090, float %3098), !dx.precise !23
  %3100 = call float @dx.op.binary.f32(i32 35, float %3093, float 0.000000e+00), !dx.precise !23
  %3101 = call float @dx.op.binary.f32(i32 35, float %3096, float 0.000000e+00), !dx.precise !23
  %3102 = call float @dx.op.binary.f32(i32 35, float %3099, float 0.000000e+00), !dx.precise !23
  %3103 = call float @dx.op.binary.f32(i32 36, float %3100, float 6.550400e+04), !dx.precise !23
  %3104 = call float @dx.op.binary.f32(i32 36, float %3101, float 6.550400e+04), !dx.precise !23
  %3105 = call float @dx.op.binary.f32(i32 36, float %3102, float 6.550400e+04), !dx.precise !23
  %3106 = fmul float %3103, 0x3FEF1185C0000000
  %3107 = call float @dx.op.tertiary.f32(i32 46, float 0x3F9B9C4460000000, float %3104, float %3106), !dx.precise !23
  %3108 = call float @dx.op.tertiary.f32(i32 46, float 0x3F6197CD40000000, float %3105, float %3107), !dx.precise !23
  %3109 = fmul float %3103, 0x3F864D13A0000000
  %3110 = call float @dx.op.tertiary.f32(i32 46, float 0x3FEF953360000000, float %3104, float %3109), !dx.precise !23
  %3111 = call float @dx.op.tertiary.f32(i32 46, float 0x3F6197CD40000000, float %3105, float %3110), !dx.precise !23
  %3112 = call float @dx.op.tertiary.f32(i32 46, float 0x3F9B9C4460000000, float %3104, float %3109), !dx.precise !23
  %3113 = call float @dx.op.tertiary.f32(i32 46, float 0x3FEEC9EAA0000000, float %3105, float %3112), !dx.precise !23
  br i1 %2938, label %3114, label %3271
; <label>:3114
  %3115 = fcmp ogt float %3108, 0.000000e+00
  %3116 = select i1 %3115, float %3108, float 0x3F10000000000000
  %3117 = call float @dx.op.unary.f32(i32 23, float %3116), !dx.precise !23
  %3118 = fmul float %3117, 0x3FD3441360000000
  %3119 = fcmp ugt float %3118, 0xC0150A6C00000000
  br i1 %3119, label %3120, label %3163
; <label>:3120
  %3121 = fcmp olt float %3118, 0x4012B1FBE0000000
  br i1 %3121, label %3122, label %3163
; <label>:3122
  %3123 = fcmp olt float %3118, 0xBFE7D4CEC0000000
  br i1 %3123, label %3124, label %3128
; <label>:3124
  %3125 = fadd float %3118, 0x40150A6C00000000
  %3126 = fmul float %3125, 3.000000e+00
  %3127 = fdiv float %3126, 0x40120FD220000000
  br label %3132
; <label>:3128
  %3129 = fadd float %3118, 0x3FE7D4CEC0000000
  %3130 = fmul float %3129, 3.000000e+00
  %3131 = fdiv float %3130, 0x4015AC95C0000000
  br label %3132
; <label>:3132
  %3133 = phi float [ %3127, %3124 ], [ %3131, %3128 ]
  %3134 = fptosi float %3133 to i32
  %3135 = sitofp i32 %3134 to float
  %3136 = fsub float %3133, %3135
  %3137 = icmp eq i32 %3134, 0
  br i1 %3123, label %3138, label %3144
; <label>:3138
  br i1 %3137, label %3149, label %3139
; <label>:3139
  %3140 = icmp eq i32 %3134, 1
  %3141 = select i1 %3140, float -4.000000e+00, float 0xC009424EA0000000
  %3142 = select i1 %3140, float 0xC009424EA0000000, float 0xBFDF0E5600000000
  %3143 = select i1 %3140, float 0xBFDF0E5600000000, float 0x3FFD904FE0000000
  br label %3149
; <label>:3144
  br i1 %3137, label %3149, label %3145
; <label>:3145
  %3146 = icmp eq i32 %3134, 1
  %3147 = select i1 %3146, float 0x4000A5F360000000, float 0x400D585180000000
  %3148 = select i1 %3146, float 0x400D585180000000, float 4.000000e+00
  br label %3149
; <label>:3149
  %3150 = phi float [ -4.000000e+00, %3138 ], [ 0xBFE6FE58E0000000, %3144 ], [ %3141, %3139 ], [ %3147, %3145 ]
  %3151 = phi float [ -4.000000e+00, %3138 ], [ 0x4000A5F360000000, %3144 ], [ %3142, %3139 ], [ %3148, %3145 ]
  %3152 = phi float [ 0xC009424EA0000000, %3138 ], [ 0x400D585180000000, %3144 ], [ %3143, %3139 ], [ 4.000000e+00, %3145 ]
  %3153 = fmul float %3150, 5.000000e-01
  %3154 = call float @dx.op.tertiary.f32(i32 46, float -1.000000e+00, float %3151, float %3153), !dx.precise !23
  %3155 = call float @dx.op.tertiary.f32(i32 46, float 5.000000e-01, float %3152, float %3154), !dx.precise !23
  %3156 = fsub float -0.000000e+00, %3150
  %3157 = call float @dx.op.tertiary.f32(i32 46, float 1.000000e+00, float %3151, float %3156), !dx.precise !23
  %3158 = call float @dx.op.tertiary.f32(i32 46, float 0.000000e+00, float %3152, float %3157), !dx.precise !23
  %3159 = call float @dx.op.tertiary.f32(i32 46, float 5.000000e-01, float %3151, float %3153), !dx.precise !23
  %3160 = call float @dx.op.tertiary.f32(i32 46, float 0.000000e+00, float %3152, float %3159), !dx.precise !23
  %3161 = fmul float %3136, %3136
  %3162 = call float @dx.op.dot3.f32(i32 55, float %3161, float %3136, float 1.000000e+00, float %3155, float %3158, float %3160), !dx.precise !23
  br label %3163
; <label>:3163
  %3164 = phi float [ %3162, %3149 ], [ -4.000000e+00, %3114 ], [ 4.000000e+00, %3120 ]
  %3165 = fmul float %3164, 0x400A934F00000000
  %3166 = call float @dx.op.unary.f32(i32 21, float %3165), !dx.precise !23
  %3167 = fcmp ogt float %3111, 0.000000e+00
  %3168 = select i1 %3167, float %3111, float 0x3F10000000000000
  %3169 = call float @dx.op.unary.f32(i32 23, float %3168), !dx.precise !23
  %3170 = fmul float %3169, 0x3FD3441360000000
  %3171 = fcmp ugt float %3170, 0xC0150A6C00000000
  br i1 %3171, label %3172, label %3215
; <label>:3172
  %3173 = fcmp olt float %3170, 0x4012B1FBE0000000
  br i1 %3173, label %3174, label %3215
; <label>:3174
  %3175 = fcmp olt float %3170, 0xBFE7D4CEC0000000
  br i1 %3175, label %3176, label %3180
; <label>:3176
  %3177 = fadd float %3170, 0x40150A6C00000000
  %3178 = fmul float %3177, 3.000000e+00
  %3179 = fdiv float %3178, 0x40120FD220000000
  br label %3184
; <label>:3180
  %3181 = fadd float %3170, 0x3FE7D4CEC0000000
  %3182 = fmul float %3181, 3.000000e+00
  %3183 = fdiv float %3182, 0x4015AC95C0000000
  br label %3184
; <label>:3184
  %3185 = phi float [ %3179, %3176 ], [ %3183, %3180 ]
  %3186 = fptosi float %3185 to i32
  %3187 = sitofp i32 %3186 to float
  %3188 = fsub float %3185, %3187
  %3189 = icmp eq i32 %3186, 0
  br i1 %3175, label %3190, label %3196
; <label>:3190
  br i1 %3189, label %3201, label %3191
; <label>:3191
  %3192 = icmp eq i32 %3186, 1
  %3193 = select i1 %3192, float -4.000000e+00, float 0xC009424EA0000000
  %3194 = select i1 %3192, float 0xC009424EA0000000, float 0xBFDF0E5600000000
  %3195 = select i1 %3192, float 0xBFDF0E5600000000, float 0x3FFD904FE0000000
  br label %3201
; <label>:3196
  br i1 %3189, label %3201, label %3197
; <label>:3197
  %3198 = icmp eq i32 %3186, 1
  %3199 = select i1 %3198, float 0x4000A5F360000000, float 0x400D585180000000
  %3200 = select i1 %3198, float 0x400D585180000000, float 4.000000e+00
  br label %3201
; <label>:3201
  %3202 = phi float [ -4.000000e+00, %3190 ], [ 0xBFE6FE58E0000000, %3196 ], [ %3193, %3191 ], [ %3199, %3197 ]
  %3203 = phi float [ -4.000000e+00, %3190 ], [ 0x4000A5F360000000, %3196 ], [ %3194, %3191 ], [ %3200, %3197 ]
  %3204 = phi float [ 0xC009424EA0000000, %3190 ], [ 0x400D585180000000, %3196 ], [ %3195, %3191 ], [ 4.000000e+00, %3197 ]
  %3205 = fmul float %3202, 5.000000e-01
  %3206 = call float @dx.op.tertiary.f32(i32 46, float -1.000000e+00, float %3203, float %3205), !dx.precise !23
  %3207 = call float @dx.op.tertiary.f32(i32 46, float 5.000000e-01, float %3204, float %3206), !dx.precise !23
  %3208 = fsub float -0.000000e+00, %3202
  %3209 = call float @dx.op.tertiary.f32(i32 46, float 1.000000e+00, float %3203, float %3208), !dx.precise !23
  %3210 = call float @dx.op.tertiary.f32(i32 46, float 0.000000e+00, float %3204, float %3209), !dx.precise !23
  %3211 = call float @dx.op.tertiary.f32(i32 46, float 5.000000e-01, float %3203, float %3205), !dx.precise !23
  %3212 = call float @dx.op.tertiary.f32(i32 46, float 0.000000e+00, float %3204, float %3211), !dx.precise !23
  %3213 = fmul float %3188, %3188
  %3214 = call float @dx.op.dot3.f32(i32 55, float %3213, float %3188, float 1.000000e+00, float %3207, float %3210, float %3212), !dx.precise !23
  br label %3215
; <label>:3215
  %3216 = phi float [ %3214, %3201 ], [ -4.000000e+00, %3163 ], [ 4.000000e+00, %3172 ]
  %3217 = fmul float %3216, 0x400A934F00000000
  %3218 = call float @dx.op.unary.f32(i32 21, float %3217), !dx.precise !23
  %3219 = fcmp ogt float %3113, 0.000000e+00
  %3220 = select i1 %3219, float %3113, float 0x3F10000000000000
  %3221 = call float @dx.op.unary.f32(i32 23, float %3220), !dx.precise !23
  %3222 = fmul float %3221, 0x3FD3441360000000
  %3223 = fcmp ugt float %3222, 0xC0150A6C00000000
  br i1 %3223, label %3224, label %3267
; <label>:3224
  %3225 = fcmp olt float %3222, 0x4012B1FBE0000000
  br i1 %3225, label %3226, label %3267
; <label>:3226
  %3227 = fcmp olt float %3222, 0xBFE7D4CEC0000000
  br i1 %3227, label %3228, label %3232
; <label>:3228
  %3229 = fadd float %3222, 0x40150A6C00000000
  %3230 = fmul float %3229, 3.000000e+00
  %3231 = fdiv float %3230, 0x40120FD220000000
  br label %3236
; <label>:3232
  %3233 = fadd float %3222, 0x3FE7D4CEC0000000
  %3234 = fmul float %3233, 3.000000e+00
  %3235 = fdiv float %3234, 0x4015AC95C0000000
  br label %3236
; <label>:3236
  %3237 = phi float [ %3231, %3228 ], [ %3235, %3232 ]
  %3238 = fptosi float %3237 to i32
  %3239 = sitofp i32 %3238 to float
  %3240 = fsub float %3237, %3239
  %3241 = icmp eq i32 %3238, 0
  br i1 %3227, label %3242, label %3248
; <label>:3242
  br i1 %3241, label %3253, label %3243
; <label>:3243
  %3244 = icmp eq i32 %3238, 1
  %3245 = select i1 %3244, float -4.000000e+00, float 0xC009424EA0000000
  %3246 = select i1 %3244, float 0xC009424EA0000000, float 0xBFDF0E5600000000
  %3247 = select i1 %3244, float 0xBFDF0E5600000000, float 0x3FFD904FE0000000
  br label %3253
; <label>:3248
  br i1 %3241, label %3253, label %3249
; <label>:3249
  %3250 = icmp eq i32 %3238, 1
  %3251 = select i1 %3250, float 0x4000A5F360000000, float 0x400D585180000000
  %3252 = select i1 %3250, float 0x400D585180000000, float 4.000000e+00
  br label %3253
; <label>:3253
  %3254 = phi float [ -4.000000e+00, %3242 ], [ 0xBFE6FE58E0000000, %3248 ], [ %3245, %3243 ], [ %3251, %3249 ]
  %3255 = phi float [ -4.000000e+00, %3242 ], [ 0x4000A5F360000000, %3248 ], [ %3246, %3243 ], [ %3252, %3249 ]
  %3256 = phi float [ 0xC009424EA0000000, %3242 ], [ 0x400D585180000000, %3248 ], [ %3247, %3243 ], [ 4.000000e+00, %3249 ]
  %3257 = fmul float %3254, 5.000000e-01
  %3258 = call float @dx.op.tertiary.f32(i32 46, float -1.000000e+00, float %3255, float %3257), !dx.precise !23
  %3259 = call float @dx.op.tertiary.f32(i32 46, float 5.000000e-01, float %3256, float %3258), !dx.precise !23
  %3260 = fsub float -0.000000e+00, %3254
  %3261 = call float @dx.op.tertiary.f32(i32 46, float 1.000000e+00, float %3255, float %3260), !dx.precise !23
  %3262 = call float @dx.op.tertiary.f32(i32 46, float 0.000000e+00, float %3256, float %3261), !dx.precise !23
  %3263 = call float @dx.op.tertiary.f32(i32 46, float 5.000000e-01, float %3255, float %3257), !dx.precise !23
  %3264 = call float @dx.op.tertiary.f32(i32 46, float 0.000000e+00, float %3256, float %3263), !dx.precise !23
  %3265 = fmul float %3240, %3240
  %3266 = call float @dx.op.dot3.f32(i32 55, float %3265, float %3240, float 1.000000e+00, float %3259, float %3262, float %3264), !dx.precise !23
  br label %3267
; <label>:3267
  %3268 = phi float [ %3266, %3253 ], [ -4.000000e+00, %3215 ], [ 4.000000e+00, %3224 ]
  %3269 = fmul float %3268, 0x400A934F00000000
  %3270 = call float @dx.op.unary.f32(i32 21, float %3269), !dx.precise !23
  br label %3271
; <label>:3271
  %3272 = phi float [ %3166, %3267 ], [ %3108, %3080 ]
  %3273 = phi float [ %3218, %3267 ], [ %3111, %3080 ]
  %3274 = phi float [ %3270, %3267 ], [ %3113, %3080 ]
  br i1 %2938, label %4377, label %3275
; <label>:3275
  %3276 = fdiv float 1.000000e+00, %214
  %3277 = fdiv float 0x3F1A36E2E0000000, %253
  %3278 = call float @dx.op.unary.f32(i32 23, float %3277), !dx.precise !23
  %3279 = fmul float %3276, %3278
  %3280 = call float @dx.op.unary.f32(i32 21, float %3279), !dx.precise !23
  %3281 = fmul float %3280, 4.800000e+01
  %3282 = fsub float 0x3F9CD03140000000, %3281
  %3283 = fdiv float 0x3FA8DEF2E0000000, %3282
  %3284 = fdiv float %256, %253
  %3285 = call float @dx.op.unary.f32(i32 23, float %3284), !dx.precise !23
  %3286 = fmul float %3276, %3285
  %3287 = call float @dx.op.unary.f32(i32 21, float %3286), !dx.precise !23
  %3288 = fmul float %3287, 4.800000e+01
  %3289 = fdiv float %3288, 4.800000e+01
  %3290 = call float @dx.op.unary.f32(i32 23, float %3289), !dx.precise !23
  %3291 = fmul float %3290, 0x3FD3441360000000
  %3292 = fmul float %3291, 1.150000e+01
  %3293 = fdiv float %3292, 0x40028CD160000000
  %3294 = fadd float %3293, 6.500000e+00
  %3295 = fmul float %3289, 0x4047FD70A0000000
  %3296 = fadd float %3295, 0x3F947AE140000000
  %3297 = fdiv float %3296, 0x4013333340000000
  %3298 = call float @dx.op.unary.f32(i32 23, float %3297), !dx.precise !23
  %3299 = fmul float %3298, 0x3FD3441360000000
  %3300 = call float @dx.op.unary.f32(i32 21, float %3294), !dx.precise !23
  %3301 = fmul float %3300, 0x3FC70A3D80000000
  %3302 = fcmp ogt float %3301, 0.000000e+00
  %3303 = select i1 %3302, float %3301, float 0x3F10000000000000
  %3304 = call float @dx.op.unary.f32(i32 23, float %3303), !dx.precise !23
  %3305 = fmul float %3304, 0x3FD3441360000000
  %3306 = fcmp ugt float %3305, 0xC0150A6C00000000
  br i1 %3306, label %3307, label %3350
; <label>:3307
  %3308 = fcmp olt float %3305, 0x4012B1FBE0000000
  br i1 %3308, label %3309, label %3350
; <label>:3309
  %3310 = fcmp olt float %3305, 0xBFE7D4CEC0000000
  br i1 %3310, label %3311, label %3315
; <label>:3311
  %3312 = fadd float %3305, 0x40150A6C00000000
  %3313 = fmul float %3312, 3.000000e+00
  %3314 = fdiv float %3313, 0x40120FD220000000
  br label %3319
; <label>:3315
  %3316 = fadd float %3305, 0x3FE7D4CEC0000000
  %3317 = fmul float %3316, 3.000000e+00
  %3318 = fdiv float %3317, 0x4015AC95C0000000
  br label %3319
; <label>:3319
  %3320 = phi float [ %3314, %3311 ], [ %3318, %3315 ]
  %3321 = fptosi float %3320 to i32
  %3322 = sitofp i32 %3321 to float
  %3323 = fsub float %3320, %3322
  %3324 = icmp eq i32 %3321, 0
  br i1 %3310, label %3325, label %3331
; <label>:3325
  br i1 %3324, label %3336, label %3326
; <label>:3326
  %3327 = icmp eq i32 %3321, 1
  %3328 = select i1 %3327, float -4.000000e+00, float 0xC009424EA0000000
  %3329 = select i1 %3327, float 0xC009424EA0000000, float 0xBFDF0E5600000000
  %3330 = select i1 %3327, float 0xBFDF0E5600000000, float 0x3FFD904FE0000000
  br label %3336
; <label>:3331
  br i1 %3324, label %3336, label %3332
; <label>:3332
  %3333 = icmp eq i32 %3321, 1
  %3334 = select i1 %3333, float 0x4000A5F360000000, float 0x400D585180000000
  %3335 = select i1 %3333, float 0x400D585180000000, float 4.000000e+00
  br label %3336
; <label>:3336
  %3337 = phi float [ -4.000000e+00, %3325 ], [ 0xBFE6FE58E0000000, %3331 ], [ %3328, %3326 ], [ %3334, %3332 ]
  %3338 = phi float [ -4.000000e+00, %3325 ], [ 0x4000A5F360000000, %3331 ], [ %3329, %3326 ], [ %3335, %3332 ]
  %3339 = phi float [ 0xC009424EA0000000, %3325 ], [ 0x400D585180000000, %3331 ], [ %3330, %3326 ], [ 4.000000e+00, %3332 ]
  %3340 = fmul float %3337, 5.000000e-01
  %3341 = call float @dx.op.tertiary.f32(i32 46, float -1.000000e+00, float %3338, float %3340), !dx.precise !23
  %3342 = call float @dx.op.tertiary.f32(i32 46, float 5.000000e-01, float %3339, float %3341), !dx.precise !23
  %3343 = fsub float -0.000000e+00, %3337
  %3344 = call float @dx.op.tertiary.f32(i32 46, float 1.000000e+00, float %3338, float %3343), !dx.precise !23
  %3345 = call float @dx.op.tertiary.f32(i32 46, float 0.000000e+00, float %3339, float %3344), !dx.precise !23
  %3346 = call float @dx.op.tertiary.f32(i32 46, float 5.000000e-01, float %3338, float %3340), !dx.precise !23
  %3347 = call float @dx.op.tertiary.f32(i32 46, float 0.000000e+00, float %3339, float %3346), !dx.precise !23
  %3348 = fmul float %3323, %3323
  %3349 = call float @dx.op.dot3.f32(i32 55, float %3348, float %3323, float 1.000000e+00, float %3342, float %3345, float %3347), !dx.precise !23
  br label %3350
; <label>:3350
  %3351 = phi float [ %3349, %3336 ], [ -4.000000e+00, %3275 ], [ 4.000000e+00, %3307 ]
  %3352 = fmul float %3351, 0x400A934F00000000
  %3353 = call float @dx.op.unary.f32(i32 21, float %3352), !dx.precise !23
  %3354 = fdiv float %3353, 0x4013333340000000
  %3355 = call float @dx.op.unary.f32(i32 23, float %3354), !dx.precise !23
  %3356 = fmul float %3355, 0x3FD3441360000000
  %3357 = call float @dx.op.binary.f32(i32 36, float %3294, float 0x40204906E0000000), !dx.precise !23
  %3358 = call float @dx.op.unary.f32(i32 21, float %3357), !dx.precise !23
  %3359 = fmul float %3358, 0x3FC70A3D80000000
  %3360 = fcmp ogt float %3359, 0.000000e+00
  %3361 = select i1 %3360, float %3359, float 0x3F10000000000000
  %3362 = call float @dx.op.unary.f32(i32 23, float %3361), !dx.precise !23
  %3363 = fmul float %3362, 0x3FD3441360000000
  %3364 = fcmp ugt float %3363, 0xC0150A6C00000000
  br i1 %3364, label %3365, label %3408
; <label>:3365
  %3366 = fcmp olt float %3363, 0x4012B1FBE0000000
  br i1 %3366, label %3367, label %3408
; <label>:3367
  %3368 = fcmp olt float %3363, 0xBFE7D4CEC0000000
  br i1 %3368, label %3369, label %3373
; <label>:3369
  %3370 = fadd float %3363, 0x40150A6C00000000
  %3371 = fmul float %3370, 3.000000e+00
  %3372 = fdiv float %3371, 0x40120FD220000000
  br label %3377
; <label>:3373
  %3374 = fadd float %3363, 0x3FE7D4CEC0000000
  %3375 = fmul float %3374, 3.000000e+00
  %3376 = fdiv float %3375, 0x4015AC95C0000000
  br label %3377
; <label>:3377
  %3378 = phi float [ %3372, %3369 ], [ %3376, %3373 ]
  %3379 = fptosi float %3378 to i32
  %3380 = sitofp i32 %3379 to float
  %3381 = fsub float %3378, %3380
  %3382 = icmp eq i32 %3379, 0
  br i1 %3368, label %3383, label %3389
; <label>:3383
  br i1 %3382, label %3394, label %3384
; <label>:3384
  %3385 = icmp eq i32 %3379, 1
  %3386 = select i1 %3385, float -4.000000e+00, float 0xC009424EA0000000
  %3387 = select i1 %3385, float 0xC009424EA0000000, float 0xBFDF0E5600000000
  %3388 = select i1 %3385, float 0xBFDF0E5600000000, float 0x3FFD904FE0000000
  br label %3394
; <label>:3389
  br i1 %3382, label %3394, label %3390
; <label>:3390
  %3391 = icmp eq i32 %3379, 1
  %3392 = select i1 %3391, float 0x4000A5F360000000, float 0x400D585180000000
  %3393 = select i1 %3391, float 0x400D585180000000, float 4.000000e+00
  br label %3394
; <label>:3394
  %3395 = phi float [ -4.000000e+00, %3383 ], [ 0xBFE6FE58E0000000, %3389 ], [ %3386, %3384 ], [ %3392, %3390 ]
  %3396 = phi float [ -4.000000e+00, %3383 ], [ 0x4000A5F360000000, %3389 ], [ %3387, %3384 ], [ %3393, %3390 ]
  %3397 = phi float [ 0xC009424EA0000000, %3383 ], [ 0x400D585180000000, %3389 ], [ %3388, %3384 ], [ 4.000000e+00, %3390 ]
  %3398 = fmul float %3395, 5.000000e-01
  %3399 = call float @dx.op.tertiary.f32(i32 46, float -1.000000e+00, float %3396, float %3398), !dx.precise !23
  %3400 = call float @dx.op.tertiary.f32(i32 46, float 5.000000e-01, float %3397, float %3399), !dx.precise !23
  %3401 = fsub float -0.000000e+00, %3395
  %3402 = call float @dx.op.tertiary.f32(i32 46, float 1.000000e+00, float %3396, float %3401), !dx.precise !23
  %3403 = call float @dx.op.tertiary.f32(i32 46, float 0.000000e+00, float %3397, float %3402), !dx.precise !23
  %3404 = call float @dx.op.tertiary.f32(i32 46, float 5.000000e-01, float %3396, float %3398), !dx.precise !23
  %3405 = call float @dx.op.tertiary.f32(i32 46, float 0.000000e+00, float %3397, float %3404), !dx.precise !23
  %3406 = fmul float %3381, %3381
  %3407 = call float @dx.op.dot3.f32(i32 55, float %3406, float %3381, float 1.000000e+00, float %3400, float %3403, float %3405), !dx.precise !23
  br label %3408
; <label>:3408
  %3409 = phi float [ %3407, %3394 ], [ -4.000000e+00, %3350 ], [ 4.000000e+00, %3365 ]
  %3410 = fmul float %3409, 0x400A934F00000000
  %3411 = call float @dx.op.unary.f32(i32 21, float %3410), !dx.precise !23
  %3412 = fdiv float %3411, 0x4013333340000000
  %3413 = call float @dx.op.unary.f32(i32 23, float %3412), !dx.precise !23
  %3414 = fmul float %3413, 0x3FD3441360000000
  %3415 = fcmp olt float %3414, %3356
  br i1 %3415, label %3416, label %3467
; <label>:3416
  %3417 = fdiv float %3356, %3299
  %3418 = fadd float %3417, 0xBFF13B13C0000000
  %3419 = fdiv float %3418, 0x3FF3E8B440000000
  %3420 = call float @dx.op.binary.f32(i32 36, float %3419, float 1.000000e+00), !dx.precise !23
  %3421 = fmul float %3420, 0x3FB6C0CEE0000000
  %3422 = fsub float 0xBFB3B13B20000000, %3421
  %3423 = fmul float %3420, 0x3FB6C0CCE0000000
  %3424 = fadd float %3423, 0x3FB3B13B20000000
  %3425 = fmul float %3420, 0x3FCCA52240000000
  %3426 = fadd float %3425, 0x3FCD89D8C0000000
  %3427 = fmul float %3420, 0x3FD41E3380000000
  %3428 = fadd float %3427, 0x3FD89D8A00000000
  %3429 = fmul float %3420, 0x3FD3332780000000
  %3430 = fadd float %3429, 0x3FE13B13C0000000
  %3431 = fmul float %3420, 0x3FCCCB3180000000
  %3432 = fadd float %3431, 0x3FE62762A0000000
  %3433 = fmul float %3420, 0x3FBE8AC400000000
  %3434 = fadd float %3433, 0x3FEB13B140000000
  %3435 = fmul float %3414, 7.000000e+00
  %3436 = fdiv float %3435, %3356
  %3437 = fptosi float %3436 to i32
  %3438 = icmp eq i32 %3437, 0
  br i1 %3438, label %3451, label %3439
; <label>:3439
  %3440 = icmp eq i32 %3437, 1
  br i1 %3440, label %3451, label %3441
; <label>:3441
  %3442 = icmp eq i32 %3437, 2
  br i1 %3442, label %3451, label %3443
; <label>:3443
  %3444 = icmp eq i32 %3437, 3
  br i1 %3444, label %3451, label %3445
; <label>:3445
  %3446 = icmp eq i32 %3437, 4
  br i1 %3446, label %3451, label %3447
; <label>:3447
  %3448 = icmp eq i32 %3437, 5
  %3449 = select i1 %3448, float %3432, float %3434
  %3450 = select i1 %3448, float %3434, float 1.000000e+00
  br label %3451
; <label>:3451
  %3452 = phi float [ %3422, %3416 ], [ %3424, %3439 ], [ %3426, %3441 ], [ %3428, %3443 ], [ %3430, %3445 ], [ %3449, %3447 ]
  %3453 = phi float [ %3424, %3416 ], [ %3426, %3439 ], [ %3428, %3441 ], [ %3430, %3443 ], [ %3432, %3445 ], [ %3450, %3447 ]
  %3454 = phi float [ %3426, %3416 ], [ %3428, %3439 ], [ %3430, %3441 ], [ %3432, %3443 ], [ %3434, %3445 ], [ 1.000000e+00, %3447 ]
  %3455 = fmul float %3452, 5.000000e-01
  %3456 = call float @dx.op.tertiary.f32(i32 46, float -1.000000e+00, float %3453, float %3455), !dx.precise !23
  %3457 = call float @dx.op.tertiary.f32(i32 46, float 5.000000e-01, float %3454, float %3456), !dx.precise !23
  %3458 = fsub float -0.000000e+00, %3452
  %3459 = call float @dx.op.tertiary.f32(i32 46, float 1.000000e+00, float %3453, float %3458), !dx.precise !23
  %3460 = call float @dx.op.tertiary.f32(i32 46, float 0.000000e+00, float %3454, float %3459), !dx.precise !23
  %3461 = fmul float %3457, 2.000000e+00
  %3462 = sitofp i32 %3437 to float
  %3463 = fsub float %3436, %3462
  %3464 = fmul float %3463, %3461
  %3465 = fadd float %3464, %3460
  %3466 = fmul float %3436, %3465
  br label %3467
; <label>:3467
  %3468 = phi float [ %3466, %3451 ], [ 0.000000e+00, %3408 ]
  %3469 = fdiv float %3414, %3299
  %3470 = fmul float %3468, 5.000000e-01
  %3471 = fsub float 7.000000e+00, %3470
  %3472 = fdiv float %3471, 6.500000e+00
  %3473 = call float @dx.op.binary.f32(i32 35, float %3472, float %3468), !dx.precise !23
  %3474 = fsub float %3469, %3473
  %3475 = fsub float 0x400291E400000000, %3473
  %3476 = fdiv float %3474, %3475
  %3477 = call float @dx.op.binary.f32(i32 36, float %3476, float 1.000000e+00), !dx.precise !23
  %3478 = fmul float %3473, -5.000000e-01
  %3479 = fdiv float %3478, 7.000000e+00
  %3480 = fsub float 0xBFC5390500000000, %3479
  %3481 = fmul float %3477, %3480
  %3482 = fadd float %3479, %3481
  %3483 = fmul float %3473, 5.000000e-01
  %3484 = fdiv float %3483, 7.000000e+00
  %3485 = fsub float 0x3FC5390400000000, %3484
  %3486 = fmul float %3477, %3485
  %3487 = fadd float %3484, %3486
  %3488 = fmul float %3473, 1.500000e+00
  %3489 = fdiv float %3488, 7.000000e+00
  %3490 = fsub float 0x3FDD177D80000000, %3489
  %3491 = fmul float %3477, %3490
  %3492 = fadd float %3489, %3491
  %3493 = fmul float %3473, 2.500000e+00
  %3494 = fdiv float %3493, 7.000000e+00
  %3495 = fsub float 0x3FE65DDEC0000000, %3494
  %3496 = fmul float %3477, %3495
  %3497 = fadd float %3494, %3496
  %3498 = fmul float %3473, 3.500000e+00
  %3499 = fdiv float %3498, 7.000000e+00
  %3500 = fsub float 0x3FEAD4A780000000, %3499
  %3501 = fmul float %3477, %3500
  %3502 = fadd float %3499, %3501
  %3503 = fmul float %3473, 4.500000e+00
  %3504 = fdiv float %3503, 7.000000e+00
  %3505 = fsub float 0x3FED5A2F00000000, %3504
  %3506 = fmul float %3477, %3505
  %3507 = fadd float %3504, %3506
  %3508 = fmul float %3473, 5.500000e+00
  %3509 = fdiv float %3508, 7.000000e+00
  %3510 = fsub float 0x3FEEE509C0000000, %3509
  %3511 = fmul float %3477, %3510
  %3512 = fadd float %3509, %3511
  %3513 = fdiv float %3470, 7.000000e+00
  %3514 = fsub float 1.000000e+00, %3513
  %3515 = fadd float %3513, 1.000000e+00
  %3516 = fmul float %3299, %3482
  %3517 = fadd float %3516, 0x3FE5CCBA80000000
  %3518 = fmul float %3299, %3487
  %3519 = fadd float %3518, 0x3FE5CCBA80000000
  %3520 = fmul float %3299, %3492
  %3521 = fadd float %3520, 0x3FE5CCBA80000000
  %3522 = fmul float %3299, %3497
  %3523 = fadd float %3522, 0x3FE5CCBA80000000
  %3524 = fmul float %3299, %3502
  %3525 = fadd float %3524, 0x3FE5CCBA80000000
  %3526 = fmul float %3299, %3507
  %3527 = fadd float %3526, 0x3FE5CCBA80000000
  %3528 = fmul float %3299, %3512
  %3529 = fadd float %3528, 0x3FE5CCBA80000000
  %3530 = fmul float %3299, %3514
  %3531 = fadd float %3530, 0x3FE5CCBA80000000
  %3532 = fmul float %3299, %3515
  %3533 = fadd float %3532, 0x3FE5CCBA80000000
  %3534 = fadd float %3414, 0x3FE5CCBA80000000
  %3535 = fcmp olt float %3272, 0x3F804AAF80000000
  br i1 %3535, label %3536, label %3543
; <label>:3536
  %3537 = fdiv float %3272, 0x3F804AAF80000000
  %3538 = call float @dx.op.unary.f32(i32 23, float %3537), !dx.precise !23
  %3539 = fmul float %3283, %3538
  %3540 = call float @dx.op.unary.f32(i32 21, float %3539), !dx.precise !23
  %3541 = fmul float %3282, %3540
  %3542 = fadd float %3281, %3541
  br label %3674
; <label>:3543
  %3544 = fcmp ogt float %3272, 0.000000e+00
  %3545 = select i1 %3544, float %3272, float 0x3F10000000000000
  %3546 = call float @dx.op.unary.f32(i32 23, float %3545), !dx.precise !23
  %3547 = fmul float %3546, 0x3FD3441360000000
  %3548 = fcmp ugt float %3547, 0xC0150A6C00000000
  br i1 %3548, label %3549, label %3592
; <label>:3549
  %3550 = fcmp olt float %3547, 0x4012B1FBE0000000
  br i1 %3550, label %3551, label %3592
; <label>:3551
  %3552 = fcmp olt float %3547, 0xBFE7D4CEC0000000
  br i1 %3552, label %3553, label %3557
; <label>:3553
  %3554 = fadd float %3547, 0x40150A6C00000000
  %3555 = fmul float %3554, 3.000000e+00
  %3556 = fdiv float %3555, 0x40120FD220000000
  br label %3561
; <label>:3557
  %3558 = fadd float %3547, 0x3FE7D4CEC0000000
  %3559 = fmul float %3558, 3.000000e+00
  %3560 = fdiv float %3559, 0x4015AC95C0000000
  br label %3561
; <label>:3561
  %3562 = phi float [ %3556, %3553 ], [ %3560, %3557 ]
  %3563 = fptosi float %3562 to i32
  %3564 = sitofp i32 %3563 to float
  %3565 = fsub float %3562, %3564
  %3566 = icmp eq i32 %3563, 0
  br i1 %3552, label %3567, label %3573
; <label>:3567
  br i1 %3566, label %3578, label %3568
; <label>:3568
  %3569 = icmp eq i32 %3563, 1
  %3570 = select i1 %3569, float -4.000000e+00, float 0xC009424EA0000000
  %3571 = select i1 %3569, float 0xC009424EA0000000, float 0xBFDF0E5600000000
  %3572 = select i1 %3569, float 0xBFDF0E5600000000, float 0x3FFD904FE0000000
  br label %3578
; <label>:3573
  br i1 %3566, label %3578, label %3574
; <label>:3574
  %3575 = icmp eq i32 %3563, 1
  %3576 = select i1 %3575, float 0x4000A5F360000000, float 0x400D585180000000
  %3577 = select i1 %3575, float 0x400D585180000000, float 4.000000e+00
  br label %3578
; <label>:3578
  %3579 = phi float [ -4.000000e+00, %3567 ], [ 0xBFE6FE58E0000000, %3573 ], [ %3570, %3568 ], [ %3576, %3574 ]
  %3580 = phi float [ -4.000000e+00, %3567 ], [ 0x4000A5F360000000, %3573 ], [ %3571, %3568 ], [ %3577, %3574 ]
  %3581 = phi float [ 0xC009424EA0000000, %3567 ], [ 0x400D585180000000, %3573 ], [ %3572, %3568 ], [ 4.000000e+00, %3574 ]
  %3582 = fmul float %3579, 5.000000e-01
  %3583 = call float @dx.op.tertiary.f32(i32 46, float -1.000000e+00, float %3580, float %3582), !dx.precise !23
  %3584 = call float @dx.op.tertiary.f32(i32 46, float 5.000000e-01, float %3581, float %3583), !dx.precise !23
  %3585 = fsub float -0.000000e+00, %3579
  %3586 = call float @dx.op.tertiary.f32(i32 46, float 1.000000e+00, float %3580, float %3585), !dx.precise !23
  %3587 = call float @dx.op.tertiary.f32(i32 46, float 0.000000e+00, float %3581, float %3586), !dx.precise !23
  %3588 = call float @dx.op.tertiary.f32(i32 46, float 5.000000e-01, float %3580, float %3582), !dx.precise !23
  %3589 = call float @dx.op.tertiary.f32(i32 46, float 0.000000e+00, float %3581, float %3588), !dx.precise !23
  %3590 = fmul float %3565, %3565
  %3591 = call float @dx.op.dot3.f32(i32 55, float %3590, float %3565, float 1.000000e+00, float %3584, float %3587, float %3589), !dx.precise !23
  br label %3592
; <label>:3592
  %3593 = phi float [ %3591, %3578 ], [ -4.000000e+00, %3543 ], [ 4.000000e+00, %3549 ]
  %3594 = fmul float %3593, 0x400A934F00000000
  %3595 = call float @dx.op.unary.f32(i32 21, float %3594), !dx.precise !23
  %3596 = fcmp ogt float %3595, 0.000000e+00
  %3597 = select i1 %3596, float %3595, float 0x3F10000000000000
  %3598 = call float @dx.op.unary.f32(i32 23, float %3597), !dx.precise !23
  %3599 = fmul float %3598, 0x3FD3441360000000
  %3600 = fcmp ugt float %3599, 0xC004533280000000
  br i1 %3600, label %3601, label %3668
; <label>:3601
  %3602 = fcmp olt float %3599, %3534
  br i1 %3602, label %3603, label %3662
; <label>:3603
  %3604 = fcmp olt float %3599, 0x3FE5CCBA40000000
  br i1 %3604, label %3605, label %3609
; <label>:3605
  %3606 = fadd float %3599, 0x4004533280000000
  %3607 = fmul float %3606, 7.000000e+00
  %3608 = fdiv float %3607, 0x4009C66100000000
  br label %3614
; <label>:3609
  %3610 = fadd float %3599, 0xBFE5CCBA40000000
  %3611 = fmul float %3610, 7.000000e+00
  %3612 = fadd float %3534, 0xBFE5CCBA40000000
  %3613 = fdiv float %3611, %3612
  br label %3614
; <label>:3614
  %3615 = phi float [ %3608, %3605 ], [ %3613, %3609 ]
  %3616 = fptosi float %3615 to i32
  %3617 = sitofp i32 %3616 to float
  %3618 = fsub float %3615, %3617
  %3619 = icmp eq i32 %3616, 0
  br i1 %3604, label %3620, label %3634
; <label>:3620
  br i1 %3619, label %3648, label %3621
; <label>:3621
  %3622 = icmp eq i32 %3616, 1
  br i1 %3622, label %3648, label %3623
; <label>:3623
  %3624 = icmp eq i32 %3616, 2
  br i1 %3624, label %3648, label %3625
; <label>:3625
  %3626 = icmp eq i32 %3616, 3
  br i1 %3626, label %3648, label %3627
; <label>:3627
  %3628 = icmp eq i32 %3616, 4
  br i1 %3628, label %3648, label %3629
; <label>:3629
  %3630 = icmp eq i32 %3616, 5
  %3631 = select i1 %3630, float 0xBFDCAC0840000000, float 0x3F75379FA0000000
  %3632 = select i1 %3630, float 0x3F75379FA0000000, float 0x3FDCDEF440000000
  %3633 = select i1 %3630, float 0x3FDCDEF440000000, float 0x3FED29FAC0000000
  br label %3648
; <label>:3634
  br i1 %3619, label %3648, label %3635
; <label>:3635
  %3636 = icmp eq i32 %3616, 1
  br i1 %3636, label %3648, label %3637
; <label>:3637
  %3638 = icmp eq i32 %3616, 2
  br i1 %3638, label %3648, label %3639
; <label>:3639
  %3640 = icmp eq i32 %3616, 3
  br i1 %3640, label %3648, label %3641
; <label>:3641
  %3642 = icmp eq i32 %3616, 4
  br i1 %3642, label %3648, label %3643
; <label>:3643
  %3644 = icmp eq i32 %3616, 5
  %3645 = select i1 %3644, float %3527, float %3529
  %3646 = select i1 %3644, float %3529, float %3531
  %3647 = select i1 %3644, float %3531, float %3533
  br label %3648
; <label>:3648
  %3649 = phi float [ 0xBFFB2EFB20000000, %3620 ], [ 0xBFFB2EFB20000000, %3621 ], [ 0xBFF7A57A80000000, %3623 ], [ 0xBFF3AA64C0000000, %3625 ], [ 0xBFEBAC7100000000, %3627 ], [ %3631, %3629 ], [ %3517, %3634 ], [ %3519, %3635 ], [ %3521, %3637 ], [ %3523, %3639 ], [ %3525, %3641 ], [ %3645, %3643 ]
  %3650 = phi float [ 0xBFFB2EFB20000000, %3620 ], [ 0xBFF7A57A80000000, %3621 ], [ 0xBFF3AA64C0000000, %3623 ], [ 0xBFEBAC7100000000, %3625 ], [ 0xBFDCAC0840000000, %3627 ], [ %3632, %3629 ], [ %3519, %3634 ], [ %3521, %3635 ], [ %3523, %3637 ], [ %3525, %3639 ], [ %3527, %3641 ], [ %3646, %3643 ]
  %3651 = phi float [ 0xBFF7A57A80000000, %3620 ], [ 0xBFF3AA64C0000000, %3621 ], [ 0xBFEBAC7100000000, %3623 ], [ 0xBFDCAC0840000000, %3625 ], [ 0x3F75379FA0000000, %3627 ], [ %3633, %3629 ], [ %3521, %3634 ], [ %3523, %3635 ], [ %3525, %3637 ], [ %3527, %3639 ], [ %3529, %3641 ], [ %3647, %3643 ]
  %3652 = fmul float %3649, 5.000000e-01
  %3653 = call float @dx.op.tertiary.f32(i32 46, float -1.000000e+00, float %3650, float %3652), !dx.precise !23
  %3654 = call float @dx.op.tertiary.f32(i32 46, float 5.000000e-01, float %3651, float %3653), !dx.precise !23
  %3655 = fsub float -0.000000e+00, %3649
  %3656 = call float @dx.op.tertiary.f32(i32 46, float 1.000000e+00, float %3650, float %3655), !dx.precise !23
  %3657 = call float @dx.op.tertiary.f32(i32 46, float 0.000000e+00, float %3651, float %3656), !dx.precise !23
  %3658 = call float @dx.op.tertiary.f32(i32 46, float 5.000000e-01, float %3650, float %3652), !dx.precise !23
  %3659 = call float @dx.op.tertiary.f32(i32 46, float 0.000000e+00, float %3651, float %3658), !dx.precise !23
  %3660 = fmul float %3618, %3618
  %3661 = call float @dx.op.dot3.f32(i32 55, float %3660, float %3618, float 1.000000e+00, float %3654, float %3657, float %3659), !dx.precise !23
  br label %3668
; <label>:3662
  %3663 = fsub float %3599, %3534
  %3664 = fmul float %3663, 0.000000e+00
  %3665 = fadd float %3531, %3533
  %3666 = fmul float %3665, 5.000000e-01
  %3667 = fadd float %3666, %3664
  br label %3668
; <label>:3668
  %3669 = phi float [ %3661, %3648 ], [ %3667, %3662 ], [ 0xBFFB2EFB20000000, %3592 ]
  %3670 = fmul float %3669, 0x400A934F00000000
  %3671 = call float @dx.op.unary.f32(i32 21, float %3670), !dx.precise !23
  %3672 = fadd float %3671, 0xBF947AE140000000
  %3673 = fmul float %3672, 0x3FF001B520000000
  br label %3674
; <label>:3674
  %3675 = phi float [ %3542, %3536 ], [ %3673, %3668 ]
  %3676 = fcmp olt float %3273, 0x3F804AAF80000000
  br i1 %3676, label %3677, label %3684
; <label>:3677
  %3678 = fdiv float %3273, 0x3F804AAF80000000
  %3679 = call float @dx.op.unary.f32(i32 23, float %3678), !dx.precise !23
  %3680 = fmul float %3283, %3679
  %3681 = call float @dx.op.unary.f32(i32 21, float %3680), !dx.precise !23
  %3682 = fmul float %3282, %3681
  %3683 = fadd float %3281, %3682
  br label %3815
; <label>:3684
  %3685 = fcmp ogt float %3273, 0.000000e+00
  %3686 = select i1 %3685, float %3273, float 0x3F10000000000000
  %3687 = call float @dx.op.unary.f32(i32 23, float %3686), !dx.precise !23
  %3688 = fmul float %3687, 0x3FD3441360000000
  %3689 = fcmp ugt float %3688, 0xC0150A6C00000000
  br i1 %3689, label %3690, label %3733
; <label>:3690
  %3691 = fcmp olt float %3688, 0x4012B1FBE0000000
  br i1 %3691, label %3692, label %3733
; <label>:3692
  %3693 = fcmp olt float %3688, 0xBFE7D4CEC0000000
  br i1 %3693, label %3694, label %3698
; <label>:3694
  %3695 = fadd float %3688, 0x40150A6C00000000
  %3696 = fmul float %3695, 3.000000e+00
  %3697 = fdiv float %3696, 0x40120FD220000000
  br label %3702
; <label>:3698
  %3699 = fadd float %3688, 0x3FE7D4CEC0000000
  %3700 = fmul float %3699, 3.000000e+00
  %3701 = fdiv float %3700, 0x4015AC95C0000000
  br label %3702
; <label>:3702
  %3703 = phi float [ %3697, %3694 ], [ %3701, %3698 ]
  %3704 = fptosi float %3703 to i32
  %3705 = sitofp i32 %3704 to float
  %3706 = fsub float %3703, %3705
  %3707 = icmp eq i32 %3704, 0
  br i1 %3693, label %3708, label %3714
; <label>:3708
  br i1 %3707, label %3719, label %3709
; <label>:3709
  %3710 = icmp eq i32 %3704, 1
  %3711 = select i1 %3710, float -4.000000e+00, float 0xC009424EA0000000
  %3712 = select i1 %3710, float 0xC009424EA0000000, float 0xBFDF0E5600000000
  %3713 = select i1 %3710, float 0xBFDF0E5600000000, float 0x3FFD904FE0000000
  br label %3719
; <label>:3714
  br i1 %3707, label %3719, label %3715
; <label>:3715
  %3716 = icmp eq i32 %3704, 1
  %3717 = select i1 %3716, float 0x4000A5F360000000, float 0x400D585180000000
  %3718 = select i1 %3716, float 0x400D585180000000, float 4.000000e+00
  br label %3719
; <label>:3719
  %3720 = phi float [ -4.000000e+00, %3708 ], [ 0xBFE6FE58E0000000, %3714 ], [ %3711, %3709 ], [ %3717, %3715 ]
  %3721 = phi float [ -4.000000e+00, %3708 ], [ 0x4000A5F360000000, %3714 ], [ %3712, %3709 ], [ %3718, %3715 ]
  %3722 = phi float [ 0xC009424EA0000000, %3708 ], [ 0x400D585180000000, %3714 ], [ %3713, %3709 ], [ 4.000000e+00, %3715 ]
  %3723 = fmul float %3720, 5.000000e-01
  %3724 = call float @dx.op.tertiary.f32(i32 46, float -1.000000e+00, float %3721, float %3723), !dx.precise !23
  %3725 = call float @dx.op.tertiary.f32(i32 46, float 5.000000e-01, float %3722, float %3724), !dx.precise !23
  %3726 = fsub float -0.000000e+00, %3720
  %3727 = call float @dx.op.tertiary.f32(i32 46, float 1.000000e+00, float %3721, float %3726), !dx.precise !23
  %3728 = call float @dx.op.tertiary.f32(i32 46, float 0.000000e+00, float %3722, float %3727), !dx.precise !23
  %3729 = call float @dx.op.tertiary.f32(i32 46, float 5.000000e-01, float %3721, float %3723), !dx.precise !23
  %3730 = call float @dx.op.tertiary.f32(i32 46, float 0.000000e+00, float %3722, float %3729), !dx.precise !23
  %3731 = fmul float %3706, %3706
  %3732 = call float @dx.op.dot3.f32(i32 55, float %3731, float %3706, float 1.000000e+00, float %3725, float %3728, float %3730), !dx.precise !23
  br label %3733
; <label>:3733
  %3734 = phi float [ %3732, %3719 ], [ -4.000000e+00, %3684 ], [ 4.000000e+00, %3690 ]
  %3735 = fmul float %3734, 0x400A934F00000000
  %3736 = call float @dx.op.unary.f32(i32 21, float %3735), !dx.precise !23
  %3737 = fcmp ogt float %3736, 0.000000e+00
  %3738 = select i1 %3737, float %3736, float 0x3F10000000000000
  %3739 = call float @dx.op.unary.f32(i32 23, float %3738), !dx.precise !23
  %3740 = fmul float %3739, 0x3FD3441360000000
  %3741 = fcmp ugt float %3740, 0xC004533280000000
  br i1 %3741, label %3742, label %3809
; <label>:3742
  %3743 = fcmp olt float %3740, %3534
  br i1 %3743, label %3744, label %3803
; <label>:3744
  %3745 = fcmp olt float %3740, 0x3FE5CCBA40000000
  br i1 %3745, label %3746, label %3750
; <label>:3746
  %3747 = fadd float %3740, 0x4004533280000000
  %3748 = fmul float %3747, 7.000000e+00
  %3749 = fdiv float %3748, 0x4009C66100000000
  br label %3755
; <label>:3750
  %3751 = fadd float %3740, 0xBFE5CCBA40000000
  %3752 = fmul float %3751, 7.000000e+00
  %3753 = fadd float %3534, 0xBFE5CCBA40000000
  %3754 = fdiv float %3752, %3753
  br label %3755
; <label>:3755
  %3756 = phi float [ %3749, %3746 ], [ %3754, %3750 ]
  %3757 = fptosi float %3756 to i32
  %3758 = sitofp i32 %3757 to float
  %3759 = fsub float %3756, %3758
  %3760 = icmp eq i32 %3757, 0
  br i1 %3745, label %3761, label %3775
; <label>:3761
  br i1 %3760, label %3789, label %3762
; <label>:3762
  %3763 = icmp eq i32 %3757, 1
  br i1 %3763, label %3789, label %3764
; <label>:3764
  %3765 = icmp eq i32 %3757, 2
  br i1 %3765, label %3789, label %3766
; <label>:3766
  %3767 = icmp eq i32 %3757, 3
  br i1 %3767, label %3789, label %3768
; <label>:3768
  %3769 = icmp eq i32 %3757, 4
  br i1 %3769, label %3789, label %3770
; <label>:3770
  %3771 = icmp eq i32 %3757, 5
  %3772 = select i1 %3771, float 0xBFDCAC0840000000, float 0x3F75379FA0000000
  %3773 = select i1 %3771, float 0x3F75379FA0000000, float 0x3FDCDEF440000000
  %3774 = select i1 %3771, float 0x3FDCDEF440000000, float 0x3FED29FAC0000000
  br label %3789
; <label>:3775
  br i1 %3760, label %3789, label %3776
; <label>:3776
  %3777 = icmp eq i32 %3757, 1
  br i1 %3777, label %3789, label %3778
; <label>:3778
  %3779 = icmp eq i32 %3757, 2
  br i1 %3779, label %3789, label %3780
; <label>:3780
  %3781 = icmp eq i32 %3757, 3
  br i1 %3781, label %3789, label %3782
; <label>:3782
  %3783 = icmp eq i32 %3757, 4
  br i1 %3783, label %3789, label %3784
; <label>:3784
  %3785 = icmp eq i32 %3757, 5
  %3786 = select i1 %3785, float %3527, float %3529
  %3787 = select i1 %3785, float %3529, float %3531
  %3788 = select i1 %3785, float %3531, float %3533
  br label %3789
; <label>:3789
  %3790 = phi float [ 0xBFFB2EFB20000000, %3761 ], [ 0xBFFB2EFB20000000, %3762 ], [ 0xBFF7A57A80000000, %3764 ], [ 0xBFF3AA64C0000000, %3766 ], [ 0xBFEBAC7100000000, %3768 ], [ %3772, %3770 ], [ %3517, %3775 ], [ %3519, %3776 ], [ %3521, %3778 ], [ %3523, %3780 ], [ %3525, %3782 ], [ %3786, %3784 ]
  %3791 = phi float [ 0xBFFB2EFB20000000, %3761 ], [ 0xBFF7A57A80000000, %3762 ], [ 0xBFF3AA64C0000000, %3764 ], [ 0xBFEBAC7100000000, %3766 ], [ 0xBFDCAC0840000000, %3768 ], [ %3773, %3770 ], [ %3519, %3775 ], [ %3521, %3776 ], [ %3523, %3778 ], [ %3525, %3780 ], [ %3527, %3782 ], [ %3787, %3784 ]
  %3792 = phi float [ 0xBFF7A57A80000000, %3761 ], [ 0xBFF3AA64C0000000, %3762 ], [ 0xBFEBAC7100000000, %3764 ], [ 0xBFDCAC0840000000, %3766 ], [ 0x3F75379FA0000000, %3768 ], [ %3774, %3770 ], [ %3521, %3775 ], [ %3523, %3776 ], [ %3525, %3778 ], [ %3527, %3780 ], [ %3529, %3782 ], [ %3788, %3784 ]
  %3793 = fmul float %3790, 5.000000e-01
  %3794 = call float @dx.op.tertiary.f32(i32 46, float -1.000000e+00, float %3791, float %3793), !dx.precise !23
  %3795 = call float @dx.op.tertiary.f32(i32 46, float 5.000000e-01, float %3792, float %3794), !dx.precise !23
  %3796 = fsub float -0.000000e+00, %3790
  %3797 = call float @dx.op.tertiary.f32(i32 46, float 1.000000e+00, float %3791, float %3796), !dx.precise !23
  %3798 = call float @dx.op.tertiary.f32(i32 46, float 0.000000e+00, float %3792, float %3797), !dx.precise !23
  %3799 = call float @dx.op.tertiary.f32(i32 46, float 5.000000e-01, float %3791, float %3793), !dx.precise !23
  %3800 = call float @dx.op.tertiary.f32(i32 46, float 0.000000e+00, float %3792, float %3799), !dx.precise !23
  %3801 = fmul float %3759, %3759
  %3802 = call float @dx.op.dot3.f32(i32 55, float %3801, float %3759, float 1.000000e+00, float %3795, float %3798, float %3800), !dx.precise !23
  br label %3809
; <label>:3803
  %3804 = fsub float %3740, %3534
  %3805 = fmul float %3804, 0.000000e+00
  %3806 = fadd float %3531, %3533
  %3807 = fmul float %3806, 5.000000e-01
  %3808 = fadd float %3807, %3805
  br label %3809
; <label>:3809
  %3810 = phi float [ %3802, %3789 ], [ %3808, %3803 ], [ 0xBFFB2EFB20000000, %3733 ]
  %3811 = fmul float %3810, 0x400A934F00000000
  %3812 = call float @dx.op.unary.f32(i32 21, float %3811), !dx.precise !23
  %3813 = fadd float %3812, 0xBF947AE140000000
  %3814 = fmul float %3813, 0x3FF001B520000000
  br label %3815
; <label>:3815
  %3816 = phi float [ %3683, %3677 ], [ %3814, %3809 ]
  %3817 = fcmp olt float %3274, 0x3F804AAF80000000
  br i1 %3817, label %3818, label %3825
; <label>:3818
  %3819 = fdiv float %3274, 0x3F804AAF80000000
  %3820 = call float @dx.op.unary.f32(i32 23, float %3819), !dx.precise !23
  %3821 = fmul float %3283, %3820
  %3822 = call float @dx.op.unary.f32(i32 21, float %3821), !dx.precise !23
  %3823 = fmul float %3282, %3822
  %3824 = fadd float %3281, %3823
  br label %3956
; <label>:3825
  %3826 = fcmp ogt float %3274, 0.000000e+00
  %3827 = select i1 %3826, float %3274, float 0x3F10000000000000
  %3828 = call float @dx.op.unary.f32(i32 23, float %3827), !dx.precise !23
  %3829 = fmul float %3828, 0x3FD3441360000000
  %3830 = fcmp ugt float %3829, 0xC0150A6C00000000
  br i1 %3830, label %3831, label %3874
; <label>:3831
  %3832 = fcmp olt float %3829, 0x4012B1FBE0000000
  br i1 %3832, label %3833, label %3874
; <label>:3833
  %3834 = fcmp olt float %3829, 0xBFE7D4CEC0000000
  br i1 %3834, label %3835, label %3839
; <label>:3835
  %3836 = fadd float %3829, 0x40150A6C00000000
  %3837 = fmul float %3836, 3.000000e+00
  %3838 = fdiv float %3837, 0x40120FD220000000
  br label %3843
; <label>:3839
  %3840 = fadd float %3829, 0x3FE7D4CEC0000000
  %3841 = fmul float %3840, 3.000000e+00
  %3842 = fdiv float %3841, 0x4015AC95C0000000
  br label %3843
; <label>:3843
  %3844 = phi float [ %3838, %3835 ], [ %3842, %3839 ]
  %3845 = fptosi float %3844 to i32
  %3846 = sitofp i32 %3845 to float
  %3847 = fsub float %3844, %3846
  %3848 = icmp eq i32 %3845, 0
  br i1 %3834, label %3849, label %3855
; <label>:3849
  br i1 %3848, label %3860, label %3850
; <label>:3850
  %3851 = icmp eq i32 %3845, 1
  %3852 = select i1 %3851, float -4.000000e+00, float 0xC009424EA0000000
  %3853 = select i1 %3851, float 0xC009424EA0000000, float 0xBFDF0E5600000000
  %3854 = select i1 %3851, float 0xBFDF0E5600000000, float 0x3FFD904FE0000000
  br label %3860
; <label>:3855
  br i1 %3848, label %3860, label %3856
; <label>:3856
  %3857 = icmp eq i32 %3845, 1
  %3858 = select i1 %3857, float 0x4000A5F360000000, float 0x400D585180000000
  %3859 = select i1 %3857, float 0x400D585180000000, float 4.000000e+00
  br label %3860
; <label>:3860
  %3861 = phi float [ -4.000000e+00, %3849 ], [ 0xBFE6FE58E0000000, %3855 ], [ %3852, %3850 ], [ %3858, %3856 ]
  %3862 = phi float [ -4.000000e+00, %3849 ], [ 0x4000A5F360000000, %3855 ], [ %3853, %3850 ], [ %3859, %3856 ]
  %3863 = phi float [ 0xC009424EA0000000, %3849 ], [ 0x400D585180000000, %3855 ], [ %3854, %3850 ], [ 4.000000e+00, %3856 ]
  %3864 = fmul float %3861, 5.000000e-01
  %3865 = call float @dx.op.tertiary.f32(i32 46, float -1.000000e+00, float %3862, float %3864), !dx.precise !23
  %3866 = call float @dx.op.tertiary.f32(i32 46, float 5.000000e-01, float %3863, float %3865), !dx.precise !23
  %3867 = fsub float -0.000000e+00, %3861
  %3868 = call float @dx.op.tertiary.f32(i32 46, float 1.000000e+00, float %3862, float %3867), !dx.precise !23
  %3869 = call float @dx.op.tertiary.f32(i32 46, float 0.000000e+00, float %3863, float %3868), !dx.precise !23
  %3870 = call float @dx.op.tertiary.f32(i32 46, float 5.000000e-01, float %3862, float %3864), !dx.precise !23
  %3871 = call float @dx.op.tertiary.f32(i32 46, float 0.000000e+00, float %3863, float %3870), !dx.precise !23
  %3872 = fmul float %3847, %3847
  %3873 = call float @dx.op.dot3.f32(i32 55, float %3872, float %3847, float 1.000000e+00, float %3866, float %3869, float %3871), !dx.precise !23
  br label %3874
; <label>:3874
  %3875 = phi float [ %3873, %3860 ], [ -4.000000e+00, %3825 ], [ 4.000000e+00, %3831 ]
  %3876 = fmul float %3875, 0x400A934F00000000
  %3877 = call float @dx.op.unary.f32(i32 21, float %3876), !dx.precise !23
  %3878 = fcmp ogt float %3877, 0.000000e+00
  %3879 = select i1 %3878, float %3877, float 0x3F10000000000000
  %3880 = call float @dx.op.unary.f32(i32 23, float %3879), !dx.precise !23
  %3881 = fmul float %3880, 0x3FD3441360000000
  %3882 = fcmp ugt float %3881, 0xC004533280000000
  br i1 %3882, label %3883, label %3950
; <label>:3883
  %3884 = fcmp olt float %3881, %3534
  br i1 %3884, label %3885, label %3944
; <label>:3885
  %3886 = fcmp olt float %3881, 0x3FE5CCBA40000000
  br i1 %3886, label %3887, label %3891
; <label>:3887
  %3888 = fadd float %3881, 0x4004533280000000
  %3889 = fmul float %3888, 7.000000e+00
  %3890 = fdiv float %3889, 0x4009C66100000000
  br label %3896
; <label>:3891
  %3892 = fadd float %3881, 0xBFE5CCBA40000000
  %3893 = fmul float %3892, 7.000000e+00
  %3894 = fadd float %3534, 0xBFE5CCBA40000000
  %3895 = fdiv float %3893, %3894
  br label %3896
; <label>:3896
  %3897 = phi float [ %3890, %3887 ], [ %3895, %3891 ]
  %3898 = fptosi float %3897 to i32
  %3899 = sitofp i32 %3898 to float
  %3900 = fsub float %3897, %3899
  %3901 = icmp eq i32 %3898, 0
  br i1 %3886, label %3902, label %3916
; <label>:3902
  br i1 %3901, label %3930, label %3903
; <label>:3903
  %3904 = icmp eq i32 %3898, 1
  br i1 %3904, label %3930, label %3905
; <label>:3905
  %3906 = icmp eq i32 %3898, 2
  br i1 %3906, label %3930, label %3907
; <label>:3907
  %3908 = icmp eq i32 %3898, 3
  br i1 %3908, label %3930, label %3909
; <label>:3909
  %3910 = icmp eq i32 %3898, 4
  br i1 %3910, label %3930, label %3911
; <label>:3911
  %3912 = icmp eq i32 %3898, 5
  %3913 = select i1 %3912, float 0xBFDCAC0840000000, float 0x3F75379FA0000000
  %3914 = select i1 %3912, float 0x3F75379FA0000000, float 0x3FDCDEF440000000
  %3915 = select i1 %3912, float 0x3FDCDEF440000000, float 0x3FED29FAC0000000
  br label %3930
; <label>:3916
  br i1 %3901, label %3930, label %3917
; <label>:3917
  %3918 = icmp eq i32 %3898, 1
  br i1 %3918, label %3930, label %3919
; <label>:3919
  %3920 = icmp eq i32 %3898, 2
  br i1 %3920, label %3930, label %3921
; <label>:3921
  %3922 = icmp eq i32 %3898, 3
  br i1 %3922, label %3930, label %3923
; <label>:3923
  %3924 = icmp eq i32 %3898, 4
  br i1 %3924, label %3930, label %3925
; <label>:3925
  %3926 = icmp eq i32 %3898, 5
  %3927 = select i1 %3926, float %3527, float %3529
  %3928 = select i1 %3926, float %3529, float %3531
  %3929 = select i1 %3926, float %3531, float %3533
  br label %3930
; <label>:3930
  %3931 = phi float [ 0xBFFB2EFB20000000, %3902 ], [ 0xBFFB2EFB20000000, %3903 ], [ 0xBFF7A57A80000000, %3905 ], [ 0xBFF3AA64C0000000, %3907 ], [ 0xBFEBAC7100000000, %3909 ], [ %3913, %3911 ], [ %3517, %3916 ], [ %3519, %3917 ], [ %3521, %3919 ], [ %3523, %3921 ], [ %3525, %3923 ], [ %3927, %3925 ]
  %3932 = phi float [ 0xBFFB2EFB20000000, %3902 ], [ 0xBFF7A57A80000000, %3903 ], [ 0xBFF3AA64C0000000, %3905 ], [ 0xBFEBAC7100000000, %3907 ], [ 0xBFDCAC0840000000, %3909 ], [ %3914, %3911 ], [ %3519, %3916 ], [ %3521, %3917 ], [ %3523, %3919 ], [ %3525, %3921 ], [ %3527, %3923 ], [ %3928, %3925 ]
  %3933 = phi float [ 0xBFF7A57A80000000, %3902 ], [ 0xBFF3AA64C0000000, %3903 ], [ 0xBFEBAC7100000000, %3905 ], [ 0xBFDCAC0840000000, %3907 ], [ 0x3F75379FA0000000, %3909 ], [ %3915, %3911 ], [ %3521, %3916 ], [ %3523, %3917 ], [ %3525, %3919 ], [ %3527, %3921 ], [ %3529, %3923 ], [ %3929, %3925 ]
  %3934 = fmul float %3931, 5.000000e-01
  %3935 = call float @dx.op.tertiary.f32(i32 46, float -1.000000e+00, float %3932, float %3934), !dx.precise !23
  %3936 = call float @dx.op.tertiary.f32(i32 46, float 5.000000e-01, float %3933, float %3935), !dx.precise !23
  %3937 = fsub float -0.000000e+00, %3931
  %3938 = call float @dx.op.tertiary.f32(i32 46, float 1.000000e+00, float %3932, float %3937), !dx.precise !23
  %3939 = call float @dx.op.tertiary.f32(i32 46, float 0.000000e+00, float %3933, float %3938), !dx.precise !23
  %3940 = call float @dx.op.tertiary.f32(i32 46, float 5.000000e-01, float %3932, float %3934), !dx.precise !23
  %3941 = call float @dx.op.tertiary.f32(i32 46, float 0.000000e+00, float %3933, float %3940), !dx.precise !23
  %3942 = fmul float %3900, %3900
  %3943 = call float @dx.op.dot3.f32(i32 55, float %3942, float %3900, float 1.000000e+00, float %3936, float %3939, float %3941), !dx.precise !23
  br label %3950
; <label>:3944
  %3945 = fsub float %3881, %3534
  %3946 = fmul float %3945, 0.000000e+00
  %3947 = fadd float %3531, %3533
  %3948 = fmul float %3947, 5.000000e-01
  %3949 = fadd float %3948, %3946
  br label %3950
; <label>:3950
  %3951 = phi float [ %3943, %3930 ], [ %3949, %3944 ], [ 0xBFFB2EFB20000000, %3874 ]
  %3952 = fmul float %3951, 0x400A934F00000000
  %3953 = call float @dx.op.unary.f32(i32 21, float %3952), !dx.precise !23
  %3954 = fadd float %3953, 0xBF947AE140000000
  %3955 = fmul float %3954, 0x3FF001B520000000
  br label %3956
; <label>:3956
  %3957 = phi float [ %3824, %3818 ], [ %3955, %3950 ]
  br i1 %220, label %3958, label %4118
; <label>:3958
  %3959 = call float @dx.op.dot3.f32(i32 55, float %3272, float %3273, float %3274, float 0x3FD16C3200000000, float 0x3FE59213E0000000, float 0x3FAB7D3140000000), !dx.precise !23
  %3960 = fcmp olt float %3959, 0x3F804AAF80000000
  br i1 %3960, label %3961, label %3968
; <label>:3961
  %3962 = fdiv float %3959, 0x3F804AAF80000000
  %3963 = call float @dx.op.unary.f32(i32 23, float %3962), !dx.precise !23
  %3964 = fmul float %3283, %3963
  %3965 = call float @dx.op.unary.f32(i32 21, float %3964), !dx.precise !23
  %3966 = fmul float %3282, %3965
  %3967 = fadd float %3281, %3966
  br label %4099
; <label>:3968
  %3969 = fcmp ogt float %3959, 0.000000e+00
  %3970 = select i1 %3969, float %3959, float 0x3F10000000000000
  %3971 = call float @dx.op.unary.f32(i32 23, float %3970), !dx.precise !23
  %3972 = fmul float %3971, 0x3FD3441360000000
  %3973 = fcmp ugt float %3972, 0xC0150A6C00000000
  br i1 %3973, label %3974, label %4017
; <label>:3974
  %3975 = fcmp olt float %3972, 0x4012B1FBE0000000
  br i1 %3975, label %3976, label %4017
; <label>:3976
  %3977 = fcmp olt float %3972, 0xBFE7D4CEC0000000
  br i1 %3977, label %3978, label %3982
; <label>:3978
  %3979 = fadd float %3972, 0x40150A6C00000000
  %3980 = fmul float %3979, 3.000000e+00
  %3981 = fdiv float %3980, 0x40120FD220000000
  br label %3986
; <label>:3982
  %3983 = fadd float %3972, 0x3FE7D4CEC0000000
  %3984 = fmul float %3983, 3.000000e+00
  %3985 = fdiv float %3984, 0x4015AC95C0000000
  br label %3986
; <label>:3986
  %3987 = phi float [ %3981, %3978 ], [ %3985, %3982 ]
  %3988 = fptosi float %3987 to i32
  %3989 = sitofp i32 %3988 to float
  %3990 = fsub float %3987, %3989
  %3991 = icmp eq i32 %3988, 0
  br i1 %3977, label %3992, label %3998
; <label>:3992
  br i1 %3991, label %4003, label %3993
; <label>:3993
  %3994 = icmp eq i32 %3988, 1
  %3995 = select i1 %3994, float -4.000000e+00, float 0xC009424EA0000000
  %3996 = select i1 %3994, float 0xC009424EA0000000, float 0xBFDF0E5600000000
  %3997 = select i1 %3994, float 0xBFDF0E5600000000, float 0x3FFD904FE0000000
  br label %4003
; <label>:3998
  br i1 %3991, label %4003, label %3999
; <label>:3999
  %4000 = icmp eq i32 %3988, 1
  %4001 = select i1 %4000, float 0x4000A5F360000000, float 0x400D585180000000
  %4002 = select i1 %4000, float 0x400D585180000000, float 4.000000e+00
  br label %4003
; <label>:4003
  %4004 = phi float [ -4.000000e+00, %3992 ], [ 0xBFE6FE58E0000000, %3998 ], [ %3995, %3993 ], [ %4001, %3999 ]
  %4005 = phi float [ -4.000000e+00, %3992 ], [ 0x4000A5F360000000, %3998 ], [ %3996, %3993 ], [ %4002, %3999 ]
  %4006 = phi float [ 0xC009424EA0000000, %3992 ], [ 0x400D585180000000, %3998 ], [ %3997, %3993 ], [ 4.000000e+00, %3999 ]
  %4007 = fmul float %4004, 5.000000e-01
  %4008 = call float @dx.op.tertiary.f32(i32 46, float -1.000000e+00, float %4005, float %4007), !dx.precise !23
  %4009 = call float @dx.op.tertiary.f32(i32 46, float 5.000000e-01, float %4006, float %4008), !dx.precise !23
  %4010 = fsub float -0.000000e+00, %4004
  %4011 = call float @dx.op.tertiary.f32(i32 46, float 1.000000e+00, float %4005, float %4010), !dx.precise !23
  %4012 = call float @dx.op.tertiary.f32(i32 46, float 0.000000e+00, float %4006, float %4011), !dx.precise !23
  %4013 = call float @dx.op.tertiary.f32(i32 46, float 5.000000e-01, float %4005, float %4007), !dx.precise !23
  %4014 = call float @dx.op.tertiary.f32(i32 46, float 0.000000e+00, float %4006, float %4013), !dx.precise !23
  %4015 = fmul float %3990, %3990
  %4016 = call float @dx.op.dot3.f32(i32 55, float %4015, float %3990, float 1.000000e+00, float %4009, float %4012, float %4014), !dx.precise !23
  br label %4017
; <label>:4017
  %4018 = phi float [ %4016, %4003 ], [ -4.000000e+00, %3968 ], [ 4.000000e+00, %3974 ]
  %4019 = fmul float %4018, 0x400A934F00000000
  %4020 = call float @dx.op.unary.f32(i32 21, float %4019), !dx.precise !23
  %4021 = fcmp ogt float %4020, 0.000000e+00
  %4022 = select i1 %4021, float %4020, float 0x3F10000000000000
  %4023 = call float @dx.op.unary.f32(i32 23, float %4022), !dx.precise !23
  %4024 = fmul float %4023, 0x3FD3441360000000
  %4025 = fcmp ugt float %4024, 0xC004533280000000
  br i1 %4025, label %4026, label %4093
; <label>:4026
  %4027 = fcmp olt float %4024, %3534
  br i1 %4027, label %4028, label %4087
; <label>:4028
  %4029 = fcmp olt float %4024, 0x3FE5CCBA40000000
  br i1 %4029, label %4030, label %4034
; <label>:4030
  %4031 = fadd float %4024, 0x4004533280000000
  %4032 = fmul float %4031, 7.000000e+00
  %4033 = fdiv float %4032, 0x4009C66100000000
  br label %4039
; <label>:4034
  %4035 = fadd float %4024, 0xBFE5CCBA40000000
  %4036 = fmul float %4035, 7.000000e+00
  %4037 = fadd float %3534, 0xBFE5CCBA40000000
  %4038 = fdiv float %4036, %4037
  br label %4039
; <label>:4039
  %4040 = phi float [ %4033, %4030 ], [ %4038, %4034 ]
  %4041 = fptosi float %4040 to i32
  %4042 = sitofp i32 %4041 to float
  %4043 = fsub float %4040, %4042
  %4044 = icmp eq i32 %4041, 0
  br i1 %4029, label %4045, label %4059
; <label>:4045
  br i1 %4044, label %4073, label %4046
; <label>:4046
  %4047 = icmp eq i32 %4041, 1
  br i1 %4047, label %4073, label %4048
; <label>:4048
  %4049 = icmp eq i32 %4041, 2
  br i1 %4049, label %4073, label %4050
; <label>:4050
  %4051 = icmp eq i32 %4041, 3
  br i1 %4051, label %4073, label %4052
; <label>:4052
  %4053 = icmp eq i32 %4041, 4
  br i1 %4053, label %4073, label %4054
; <label>:4054
  %4055 = icmp eq i32 %4041, 5
  %4056 = select i1 %4055, float 0xBFDCAC0840000000, float 0x3F75379FA0000000
  %4057 = select i1 %4055, float 0x3F75379FA0000000, float 0x3FDCDEF440000000
  %4058 = select i1 %4055, float 0x3FDCDEF440000000, float 0x3FED29FAC0000000
  br label %4073
; <label>:4059
  br i1 %4044, label %4073, label %4060
; <label>:4060
  %4061 = icmp eq i32 %4041, 1
  br i1 %4061, label %4073, label %4062
; <label>:4062
  %4063 = icmp eq i32 %4041, 2
  br i1 %4063, label %4073, label %4064
; <label>:4064
  %4065 = icmp eq i32 %4041, 3
  br i1 %4065, label %4073, label %4066
; <label>:4066
  %4067 = icmp eq i32 %4041, 4
  br i1 %4067, label %4073, label %4068
; <label>:4068
  %4069 = icmp eq i32 %4041, 5
  %4070 = select i1 %4069, float %3527, float %3529
  %4071 = select i1 %4069, float %3529, float %3531
  %4072 = select i1 %4069, float %3531, float %3533
  br label %4073
; <label>:4073
  %4074 = phi float [ 0xBFFB2EFB20000000, %4045 ], [ 0xBFFB2EFB20000000, %4046 ], [ 0xBFF7A57A80000000, %4048 ], [ 0xBFF3AA64C0000000, %4050 ], [ 0xBFEBAC7100000000, %4052 ], [ %4056, %4054 ], [ %3517, %4059 ], [ %3519, %4060 ], [ %3521, %4062 ], [ %3523, %4064 ], [ %3525, %4066 ], [ %4070, %4068 ]
  %4075 = phi float [ 0xBFFB2EFB20000000, %4045 ], [ 0xBFF7A57A80000000, %4046 ], [ 0xBFF3AA64C0000000, %4048 ], [ 0xBFEBAC7100000000, %4050 ], [ 0xBFDCAC0840000000, %4052 ], [ %4057, %4054 ], [ %3519, %4059 ], [ %3521, %4060 ], [ %3523, %4062 ], [ %3525, %4064 ], [ %3527, %4066 ], [ %4071, %4068 ]
  %4076 = phi float [ 0xBFF7A57A80000000, %4045 ], [ 0xBFF3AA64C0000000, %4046 ], [ 0xBFEBAC7100000000, %4048 ], [ 0xBFDCAC0840000000, %4050 ], [ 0x3F75379FA0000000, %4052 ], [ %4058, %4054 ], [ %3521, %4059 ], [ %3523, %4060 ], [ %3525, %4062 ], [ %3527, %4064 ], [ %3529, %4066 ], [ %4072, %4068 ]
  %4077 = fmul float %4074, 5.000000e-01
  %4078 = call float @dx.op.tertiary.f32(i32 46, float -1.000000e+00, float %4075, float %4077), !dx.precise !23
  %4079 = call float @dx.op.tertiary.f32(i32 46, float 5.000000e-01, float %4076, float %4078), !dx.precise !23
  %4080 = fsub float -0.000000e+00, %4074
  %4081 = call float @dx.op.tertiary.f32(i32 46, float 1.000000e+00, float %4075, float %4080), !dx.precise !23
  %4082 = call float @dx.op.tertiary.f32(i32 46, float 0.000000e+00, float %4076, float %4081), !dx.precise !23
  %4083 = call float @dx.op.tertiary.f32(i32 46, float 5.000000e-01, float %4075, float %4077), !dx.precise !23
  %4084 = call float @dx.op.tertiary.f32(i32 46, float 0.000000e+00, float %4076, float %4083), !dx.precise !23
  %4085 = fmul float %4043, %4043
  %4086 = call float @dx.op.dot3.f32(i32 55, float %4085, float %4043, float 1.000000e+00, float %4079, float %4082, float %4084), !dx.precise !23
  br label %4093
; <label>:4087
  %4088 = fsub float %4024, %3534
  %4089 = fmul float %4088, 0.000000e+00
  %4090 = fadd float %3531, %3533
  %4091 = fmul float %4090, 5.000000e-01
  %4092 = fadd float %4091, %4089
  br label %4093
; <label>:4093
  %4094 = phi float [ %4086, %4073 ], [ %4092, %4087 ], [ 0xBFFB2EFB20000000, %4017 ]
  %4095 = fmul float %4094, 0x400A934F00000000
  %4096 = call float @dx.op.unary.f32(i32 21, float %4095), !dx.precise !23
  %4097 = fadd float %4096, 0xBF947AE140000000
  %4098 = fmul float %4097, 0x3FF001B520000000
  br label %4099
; <label>:4099
  %4100 = phi float [ %3967, %3961 ], [ %4098, %4093 ]
  %4101 = call float @dx.op.binary.f32(i32 35, float %3959, float 0x3E45798EE0000000), !dx.precise !23
  %4102 = fdiv float %4100, %4101
  %4103 = fmul float %3272, %4102
  %4104 = fmul float %3273, %4102
  %4105 = fmul float %3274, %4102
  %4106 = fsub float %4103, %3675
  %4107 = fsub float %4104, %3816
  %4108 = fsub float %4105, %3957
  %4109 = fmul float %223, %4106
  %4110 = fmul float %223, %4107
  %4111 = fmul float %223, %4108
  %4112 = fadd float %3675, %4109
  %4113 = fadd float %3816, %4110
  %4114 = fadd float %3957, %4111
  %4115 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %4112), !dx.precise !23
  %4116 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %4113), !dx.precise !23
  %4117 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %4114), !dx.precise !23
  br label %4118
; <label>:4118
  %4119 = phi float [ %4115, %4099 ], [ %3675, %3956 ]
  %4120 = phi float [ %4116, %4099 ], [ %3816, %3956 ]
  %4121 = phi float [ %4117, %4099 ], [ %3957, %3956 ]
  %4122 = fcmp ogt float %232, 0.000000e+00
  br i1 %4122, label %4123, label %4324
; <label>:4123
  %4124 = fmul float %4119, 0x3FE532D320000000
  %4125 = call float @dx.op.tertiary.f32(i32 46, float 0x3FC1270CC0000000, float %4120, float %4124), !dx.precise !23
  %4126 = call float @dx.op.tertiary.f32(i32 46, float 0x3FC3FDF540000000, float %4121, float %4125), !dx.precise !23
  %4127 = fmul float %4119, 0x3FD16C3200000000
  %4128 = call float @dx.op.tertiary.f32(i32 46, float 0x3FE59213E0000000, float %4120, float %4127), !dx.precise !23
  %4129 = call float @dx.op.tertiary.f32(i32 46, float 0x3FAB7D3140000000, float %4121, float %4128), !dx.precise !23
  %4130 = fmul float %4119, 0xBF76D571A0000000
  %4131 = call float @dx.op.tertiary.f32(i32 46, float 0x3F70A1FCE0000000, float %4120, float %4130), !dx.precise !23
  %4132 = call float @dx.op.tertiary.f32(i32 46, float 0x3FF02A5960000000, float %4121, float %4131), !dx.precise !23
  %4133 = fmul float %4126, 0x3FFB776740000000
  %4134 = call float @dx.op.tertiary.f32(i32 46, float 0xBFD6C34F60000000, float %4129, float %4133), !dx.precise !23
  %4135 = call float @dx.op.tertiary.f32(i32 46, float 0xBFD0372740000000, float %4132, float %4134), !dx.precise !23
  %4136 = fmul float %4126, 0xBFE5557A60000000
  %4137 = call float @dx.op.tertiary.f32(i32 46, float 0x3FF9DD1B60000000, float %4129, float %4136), !dx.precise !23
  %4138 = call float @dx.op.tertiary.f32(i32 46, float 0x3F9025A140000000, float %4132, float %4137), !dx.precise !23
  %4139 = fmul float %4126, 0x3F92102EC0000000
  %4140 = call float @dx.op.tertiary.f32(i32 46, float 0xBFA5E607A0000000, float %4129, float %4139), !dx.precise !23
  %4141 = call float @dx.op.tertiary.f32(i32 46, float 0x3FEE25B580000000, float %4132, float %4140), !dx.precise !23
  %4142 = fmul float %4135, 0x3FDA600000000000
  %4143 = call float @dx.op.tertiary.f32(i32 46, float 0x3FE0C40000000000, float %4138, float %4142), !dx.precise !23
  %4144 = call float @dx.op.tertiary.f32(i32 46, float 0x3FB0600000000000, float %4141, float %4143), !dx.precise !23
  %4145 = fmul float %4135, 0x3FC5580000000000
  %4146 = call float @dx.op.tertiary.f32(i32 46, float 0x3FE70E0000000000, float %4138, float %4145), !dx.precise !23
  %4147 = call float @dx.op.tertiary.f32(i32 46, float 0x3FBCE00000000000, float %4141, float %4146), !dx.precise !23
  %4148 = fmul float %4135, 0x3F98C00000000000
  %4149 = call float @dx.op.tertiary.f32(i32 46, float 0x3FB3500000000000, float %4138, float %4148), !dx.precise !23
  %4150 = call float @dx.op.tertiary.f32(i32 46, float 0x3FECD00000000000, float %4141, float %4149), !dx.precise !23
  %4151 = fmul float %4144, 0x4000AAAAA0000000
  %4152 = fmul float %4147, 0x4000AAAAA0000000
  %4153 = fmul float %4150, 0x4000AAAAA0000000
  %4154 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %4151), !dx.precise !23
  %4155 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %4152), !dx.precise !23
  %4156 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %4153), !dx.precise !23
  %4157 = call float @dx.op.binary.f32(i32 35, float %4154, float 0.000000e+00), !dx.precise !23
  %4158 = call float @dx.op.binary.f32(i32 35, float %4155, float 0.000000e+00), !dx.precise !23
  %4159 = call float @dx.op.binary.f32(i32 35, float %4156, float 0.000000e+00), !dx.precise !23
  %4160 = fmul float %4157, 0x3F1A36E2E0000000
  %4161 = fmul float %4158, 0x3F1A36E2E0000000
  %4162 = fmul float %4159, 0x3F1A36E2E0000000
  %4163 = call float @dx.op.unary.f32(i32 23, float %4160), !dx.precise !23
  %4164 = call float @dx.op.unary.f32(i32 23, float %4161), !dx.precise !23
  %4165 = call float @dx.op.unary.f32(i32 23, float %4162), !dx.precise !23
  %4166 = fmul float %4163, 0x3FC4640000000000
  %4167 = fmul float %4164, 0x3FC4640000000000
  %4168 = fmul float %4165, 0x3FC4640000000000
  %4169 = call float @dx.op.unary.f32(i32 21, float %4166), !dx.precise !23
  %4170 = call float @dx.op.unary.f32(i32 21, float %4167), !dx.precise !23
  %4171 = call float @dx.op.unary.f32(i32 21, float %4168), !dx.precise !23
  %4172 = fmul float %4169, 0x4032DA0000000000
  %4173 = fmul float %4170, 0x4032DA0000000000
  %4174 = fmul float %4171, 0x4032DA0000000000
  %4175 = fadd float %4172, 8.359375e-01
  %4176 = fadd float %4173, 8.359375e-01
  %4177 = fadd float %4174, 8.359375e-01
  %4178 = fmul float %4169, 1.868750e+01
  %4179 = fmul float %4170, 1.868750e+01
  %4180 = fmul float %4171, 1.868750e+01
  %4181 = fadd float %4178, 1.000000e+00
  %4182 = fadd float %4179, 1.000000e+00
  %4183 = fadd float %4180, 1.000000e+00
  %4184 = fdiv float %4175, %4181
  %4185 = fdiv float %4176, %4182
  %4186 = fdiv float %4177, %4183
  %4187 = call float @dx.op.unary.f32(i32 23, float %4184), !dx.precise !23
  %4188 = call float @dx.op.unary.f32(i32 23, float %4185), !dx.precise !23
  %4189 = call float @dx.op.unary.f32(i32 23, float %4186), !dx.precise !23
  %4190 = fmul float %4187, 7.884375e+01
  %4191 = fmul float %4188, 7.884375e+01
  %4192 = fmul float %4189, 7.884375e+01
  %4193 = call float @dx.op.unary.f32(i32 21, float %4190), !dx.precise !23
  %4194 = call float @dx.op.unary.f32(i32 21, float %4191), !dx.precise !23
  %4195 = call float @dx.op.unary.f32(i32 21, float %4192), !dx.precise !23
  %4196 = fmul float %4193, 5.000000e-01
  %4197 = call float @dx.op.tertiary.f32(i32 46, float 5.000000e-01, float %4194, float %4196), !dx.precise !23
  %4198 = call float @dx.op.tertiary.f32(i32 46, float 0.000000e+00, float %4195, float %4197), !dx.precise !23
  %4199 = fmul float %4193, 0x3FF9D20000000000
  %4200 = call float @dx.op.tertiary.f32(i32 46, float 0xC00A968000000000, float %4194, float %4199), !dx.precise !23
  %4201 = call float @dx.op.tertiary.f32(i32 46, float 0x3FFB5B0000000000, float %4195, float %4200), !dx.precise !23
  %4202 = fmul float %4193, 0x4011834000000000
  %4203 = call float @dx.op.tertiary.f32(i32 46, float 0xC010FB8000000000, float %4194, float %4202), !dx.precise !23
  %4204 = call float @dx.op.tertiary.f32(i32 46, float 0xBFC0F80000000000, float %4195, float %4203), !dx.precise !23
  %4205 = call float @dx.op.dot3.f32(i32 55, float %4119, float %4120, float %4121, float 0x3FD16C3200000000, float 0x3FE59213E0000000, float 0x3FAB7D3140000000), !dx.precise !23
  %4206 = call float @dx.op.binary.f32(i32 35, float 0x3E45798EE0000000, float %4205), !dx.precise !23
  %4207 = fdiv float %4206, 0x4013333340000000
  %4208 = call float @dx.op.unary.f32(i32 23, float %4207), !dx.precise !23
  %4209 = fsub float %242, %241
  %4210 = fsub float %4208, %241
  %4211 = fdiv float %4210, %4209
  %4212 = call float @dx.op.unary.f32(i32 7, float %4211), !dx.precise !23
  %4213 = fmul float %4212, 2.000000e+00
  %4214 = fsub float 3.000000e+00, %4213
  %4215 = fmul float %4212, %4214
  %4216 = fmul float %4212, %4215
  %4217 = fsub float %247, %246
  %4218 = fsub float %4208, %246
  %4219 = fdiv float %4218, %4217
  %4220 = call float @dx.op.unary.f32(i32 7, float %4219), !dx.precise !23
  %4221 = fmul float %4220, 2.000000e+00
  %4222 = fsub float 3.000000e+00, %4221
  %4223 = fmul float %4220, %4222
  %4224 = fmul float %4220, %4223
  %4225 = fsub float 1.000000e+00, %4224
  %4226 = fmul float %4216, %4225
  %4227 = fmul float %250, 0x3FD32E4120000000
  %4228 = fmul float %4201, %4201
  %4229 = fmul float %4204, %4204
  %4230 = fadd float %4228, %4229
  %4231 = call float @dx.op.unary.f32(i32 24, float %4230), !dx.precise !23
  %4232 = call float @dx.op.binary.f32(i32 35, float %4198, float %4227), !dx.precise !23
  %4233 = call float @dx.op.binary.f32(i32 35, float %4232, float 0x3F1A36E2E0000000), !dx.precise !23
  %4234 = fdiv float %4231, %4233
  %4235 = fsub float %237, %236
  %4236 = fsub float %4234, %236
  %4237 = fdiv float %4236, %4235
  %4238 = call float @dx.op.unary.f32(i32 7, float %4237), !dx.precise !23
  %4239 = fmul float %4238, 2.000000e+00
  %4240 = fsub float 3.000000e+00, %4239
  %4241 = fmul float %4238, %4240
  %4242 = fmul float %4238, %4241
  %4243 = fsub float 1.000000e+00, %4242
  %4244 = fmul float %232, %4226
  %4245 = fmul float %4244, %4243
  %4246 = fadd float %4245, 1.000000e+00
  %4247 = fmul float %4201, %4246
  %4248 = fmul float %4204, %4246
  %4249 = call float @dx.op.tertiary.f32(i32 46, float 0x3F81A19D60000000, float %4247, float %4198), !dx.precise !23
  %4250 = call float @dx.op.tertiary.f32(i32 46, float 0x3FBC6C7000000000, float %4248, float %4249), !dx.precise !23
  %4251 = call float @dx.op.tertiary.f32(i32 46, float 0xBF81A19D60000000, float %4247, float %4198), !dx.precise !23
  %4252 = call float @dx.op.tertiary.f32(i32 46, float 0xBFBC6C7000000000, float %4248, float %4251), !dx.precise !23
  %4253 = call float @dx.op.tertiary.f32(i32 46, float 0x3FE1EBC6E0000000, float %4247, float %4198), !dx.precise !23
  %4254 = call float @dx.op.tertiary.f32(i32 46, float 0xBFD48527E0000000, float %4248, float %4253), !dx.precise !23
  %4255 = call float @dx.op.unary.f32(i32 7, float %4250), !dx.precise !23
  %4256 = call float @dx.op.unary.f32(i32 7, float %4252), !dx.precise !23
  %4257 = call float @dx.op.unary.f32(i32 7, float %4254), !dx.precise !23
  %4258 = call float @dx.op.unary.f32(i32 23, float %4255), !dx.precise !23
  %4259 = call float @dx.op.unary.f32(i32 23, float %4256), !dx.precise !23
  %4260 = call float @dx.op.unary.f32(i32 23, float %4257), !dx.precise !23
  %4261 = fmul float %4258, 0x3F89F9B580000000
  %4262 = fmul float %4259, 0x3F89F9B580000000
  %4263 = fmul float %4260, 0x3F89F9B580000000
  %4264 = call float @dx.op.unary.f32(i32 21, float %4261), !dx.precise !23
  %4265 = call float @dx.op.unary.f32(i32 21, float %4262), !dx.precise !23
  %4266 = call float @dx.op.unary.f32(i32 21, float %4263), !dx.precise !23
  %4267 = fadd float %4264, -8.359375e-01
  %4268 = fadd float %4265, -8.359375e-01
  %4269 = fadd float %4266, -8.359375e-01
  %4270 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %4267), !dx.precise !23
  %4271 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %4268), !dx.precise !23
  %4272 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %4269), !dx.precise !23
  %4273 = fmul float %4264, 1.868750e+01
  %4274 = fmul float %4265, 1.868750e+01
  %4275 = fmul float %4266, 1.868750e+01
  %4276 = fsub float 0x4032DA0000000000, %4273
  %4277 = fsub float 0x4032DA0000000000, %4274
  %4278 = fsub float 0x4032DA0000000000, %4275
  %4279 = fdiv float %4270, %4276
  %4280 = fdiv float %4271, %4277
  %4281 = fdiv float %4272, %4278
  %4282 = call float @dx.op.unary.f32(i32 23, float %4279), !dx.precise !23
  %4283 = call float @dx.op.unary.f32(i32 23, float %4280), !dx.precise !23
  %4284 = call float @dx.op.unary.f32(i32 23, float %4281), !dx.precise !23
  %4285 = fmul float %4282, 0x40191C0D60000000
  %4286 = fmul float %4283, 0x40191C0D60000000
  %4287 = fmul float %4284, 0x40191C0D60000000
  %4288 = call float @dx.op.unary.f32(i32 21, float %4285), !dx.precise !23
  %4289 = call float @dx.op.unary.f32(i32 21, float %4286), !dx.precise !23
  %4290 = call float @dx.op.unary.f32(i32 21, float %4287), !dx.precise !23
  %4291 = fmul float %4288, 1.000000e+04
  %4292 = fmul float %4289, 1.000000e+04
  %4293 = fmul float %4290, 1.000000e+04
  %4294 = fmul float %4291, 0x400B7E2BA0000000
  %4295 = call float @dx.op.tertiary.f32(i32 46, float 0xC0040D36C0000000, float %4292, float %4294), !dx.precise !23
  %4296 = call float @dx.op.tertiary.f32(i32 46, float 0x3FB1E163C0000000, float %4293, float %4295), !dx.precise !23
  %4297 = fmul float %4291, 0xBFE9529260000000
  %4298 = call float @dx.op.tertiary.f32(i32 46, float 0x3FFFBCD3E0000000, float %4292, float %4297), !dx.precise !23
  %4299 = call float @dx.op.tertiary.f32(i32 46, float 0xBFC89C5520000000, float %4293, float %4298), !dx.precise !23
  %4300 = fmul float %4291, 0xBF9A929C40000000
  %4301 = call float @dx.op.tertiary.f32(i32 46, float 0xBFB95268C0000000, float %4292, float %4300), !dx.precise !23
  %4302 = call float @dx.op.tertiary.f32(i32 46, float 0x3FF1FF7100000000, float %4293, float %4301), !dx.precise !23
  %4303 = fmul float %4296, 0x3FE461F5E0000000
  %4304 = call float @dx.op.tertiary.f32(i32 46, float 0x3FC282CE80000000, float %4299, float %4303), !dx.precise !23
  %4305 = call float @dx.op.tertiary.f32(i32 46, float 0x3FC59DE440000000, float %4302, float %4304), !dx.precise !23
  %4306 = fmul float %4296, 0x3FD0D01480000000
  %4307 = call float @dx.op.tertiary.f32(i32 46, float 0x3FE5B22900000000, float %4299, float %4306), !dx.precise !23
  %4308 = call float @dx.op.tertiary.f32(i32 46, float 0x3FAE5CCB60000000, float %4302, float %4307), !dx.precise !23
  %4309 = fmul float %4296, 0.000000e+00
  %4310 = call float @dx.op.tertiary.f32(i32 46, float 0x3F9CBF1680000000, float %4299, float %4309), !dx.precise !23
  %4311 = call float @dx.op.tertiary.f32(i32 46, float 0x3FF0F9CB80000000, float %4302, float %4310), !dx.precise !23
  %4312 = fmul float %4305, 0x3FFA41A1C0000000
  %4313 = call float @dx.op.tertiary.f32(i32 46, float 0xBFD4C993C0000000, float %4308, float %4312), !dx.precise !23
  %4314 = call float @dx.op.tertiary.f32(i32 46, float 0xBFCE432A20000000, float %4311, float %4313), !dx.precise !23
  %4315 = fmul float %4305, 0xBFE53CB9E0000000
  %4316 = call float @dx.op.tertiary.f32(i32 46, float 0x3FF9D86600000000, float %4308, float %4315), !dx.precise !23
  %4317 = call float @dx.op.tertiary.f32(i32 46, float 0x3F91289380000000, float %4311, float %4316), !dx.precise !23
  %4318 = fmul float %4305, 0x3F8801A600000000
  %4319 = call float @dx.op.tertiary.f32(i32 46, float 0xBF80F76F00000000, float %4308, float %4318), !dx.precise !23
  %4320 = call float @dx.op.tertiary.f32(i32 46, float 0x3FEFA0EE40000000, float %4311, float %4319), !dx.precise !23
  %4321 = fdiv float %4314, 0x4000AAAAA0000000
  %4322 = fdiv float %4317, 0x4000AAAAA0000000
  %4323 = fdiv float %4320, 0x4000AAAAA0000000
  br label %4324
; <label>:4324
  %4325 = phi float [ %4321, %4123 ], [ %4119, %4118 ]
  %4326 = phi float [ %4322, %4123 ], [ %4120, %4118 ]
  %4327 = phi float [ %4323, %4123 ], [ %4121, %4118 ]
  %4328 = fdiv float %4325, 4.800000e+01
  %4329 = fdiv float %4326, 4.800000e+01
  %4330 = fdiv float %4327, 4.800000e+01
  %4331 = fmul float %4328, 0x3FE532D320000000
  %4332 = call float @dx.op.tertiary.f32(i32 46, float 0x3FC1270CC0000000, float %4329, float %4331), !dx.precise !23
  %4333 = call float @dx.op.tertiary.f32(i32 46, float 0x3FC3FDF540000000, float %4330, float %4332), !dx.precise !23
  %4334 = fmul float %4328, 0x3FD16C3200000000
  %4335 = call float @dx.op.tertiary.f32(i32 46, float 0x3FE59213E0000000, float %4329, float %4334), !dx.precise !23
  %4336 = call float @dx.op.tertiary.f32(i32 46, float 0x3FAB7D3140000000, float %4330, float %4335), !dx.precise !23
  %4337 = fmul float %4328, 0xBF76D571A0000000
  %4338 = call float @dx.op.tertiary.f32(i32 46, float 0x3F70A1FCE0000000, float %4329, float %4337), !dx.precise !23
  %4339 = call float @dx.op.tertiary.f32(i32 46, float 0x3FF02A5960000000, float %4330, float %4338), !dx.precise !23
  %4340 = fadd float %4333, %4336
  %4341 = fadd float %4340, %4339
  %4342 = fcmp oeq float %4341, 0.000000e+00
  %4343 = select i1 %4342, float 0x3DDB7CDFE0000000, float %4341
  %4344 = fdiv float %4333, %4343
  %4345 = fdiv float %4336, %4343
  %4346 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %4336), !dx.precise !23
  %4347 = call float @dx.op.unary.f32(i32 23, float %4346), !dx.precise !23
  %4348 = fmul float %214, %4347
  %4349 = call float @dx.op.unary.f32(i32 21, float %4348), !dx.precise !23
  %4350 = call float @dx.op.binary.f32(i32 35, float %4345, float 0x3DDB7CDFE0000000), !dx.precise !23
  %4351 = fdiv float 1.000000e+00, %4350
  %4352 = fmul float %4344, %4349
  %4353 = fmul float %4352, %4351
  %4354 = fsub float 1.000000e+00, %4344
  %4355 = fsub float %4354, %4345
  %4356 = fmul float %4355, %4349
  %4357 = fmul float %4356, %4351
  %4358 = fmul float %4353, 0x3FFA41A1C0000000
  %4359 = call float @dx.op.tertiary.f32(i32 46, float 0xBFD4C993C0000000, float %4349, float %4358), !dx.precise !23
  %4360 = call float @dx.op.tertiary.f32(i32 46, float 0xBFCE432A20000000, float %4357, float %4359), !dx.precise !23
  %4361 = fmul float %4353, 0xBFE53CB9E0000000
  %4362 = call float @dx.op.tertiary.f32(i32 46, float 0x3FF9D86600000000, float %4349, float %4361), !dx.precise !23
  %4363 = call float @dx.op.tertiary.f32(i32 46, float 0x3F91289380000000, float %4357, float %4362), !dx.precise !23
  %4364 = fmul float %4353, 0x3F8801A600000000
  %4365 = call float @dx.op.tertiary.f32(i32 46, float 0xBF80F76F00000000, float %4349, float %4364), !dx.precise !23
  %4366 = call float @dx.op.tertiary.f32(i32 46, float 0x3FEFA0EE40000000, float %4357, float %4365), !dx.precise !23
  %4367 = call float @dx.op.dot3.f32(i32 55, float %4360, float %4363, float %4366, float 0x3FD16C3200000000, float 0x3FE59213E0000000, float 0x3FAB7D3140000000), !dx.precise !23
  %4368 = fsub float %4360, %4367
  %4369 = fsub float %4363, %4367
  %4370 = fsub float %4366, %4367
  %4371 = fmul float %217, %4368
  %4372 = fmul float %217, %4369
  %4373 = fmul float %217, %4370
  %4374 = fadd float %4367, %4371
  %4375 = fadd float %4367, %4372
  %4376 = fadd float %4367, %4373
  br label %4990
; <label>:4377
  %4378 = fcmp ogt float %3272, 0.000000e+00
  %4379 = select i1 %4378, float %3272, float 0x3F10000000000000
  %4380 = call float @dx.op.unary.f32(i32 23, float %4379), !dx.precise !23
  %4381 = fmul float %4380, 0x3FD3441360000000
  %4382 = fcmp ugt float %4381, 0xC004533280000000
  br i1 %4382, label %4383, label %4447
; <label>:4383
  %4384 = fcmp olt float %4381, 0x4008051280000000
  br i1 %4384, label %4385, label %4443
; <label>:4385
  %4386 = fcmp olt float %4381, 0x3FE5CCBA40000000
  br i1 %4386, label %4387, label %4391
; <label>:4387
  %4388 = fadd float %4381, 0x4004533280000000
  %4389 = fmul float %4388, 7.000000e+00
  %4390 = fdiv float %4389, 0x4009C66100000000
  br label %4395
; <label>:4391
  %4392 = fadd float %4381, 0xBFE5CCBA40000000
  %4393 = fmul float %4392, 7.000000e+00
  %4394 = fdiv float %4393, 0x400291E400000000
  br label %4395
; <label>:4395
  %4396 = phi float [ %4390, %4387 ], [ %4394, %4391 ]
  %4397 = fptosi float %4396 to i32
  %4398 = sitofp i32 %4397 to float
  %4399 = fsub float %4396, %4398
  %4400 = icmp eq i32 %4397, 0
  br i1 %4386, label %4401, label %4415
; <label>:4401
  br i1 %4400, label %4429, label %4402
; <label>:4402
  %4403 = icmp eq i32 %4397, 1
  br i1 %4403, label %4429, label %4404
; <label>:4404
  %4405 = icmp eq i32 %4397, 2
  br i1 %4405, label %4429, label %4406
; <label>:4406
  %4407 = icmp eq i32 %4397, 3
  br i1 %4407, label %4429, label %4408
; <label>:4408
  %4409 = icmp eq i32 %4397, 4
  br i1 %4409, label %4429, label %4410
; <label>:4410
  %4411 = icmp eq i32 %4397, 5
  %4412 = select i1 %4411, float 0xBFDCAC0840000000, float 0x3F75379FA0000000
  %4413 = select i1 %4411, float 0x3F75379FA0000000, float 0x3FDCDEF440000000
  %4414 = select i1 %4411, float 0x3FDCDEF440000000, float 0x3FED29FAC0000000
  br label %4429
; <label>:4415
  br i1 %4400, label %4429, label %4416
; <label>:4416
  %4417 = icmp eq i32 %4397, 1
  br i1 %4417, label %4429, label %4418
; <label>:4418
  %4419 = icmp eq i32 %4397, 2
  br i1 %4419, label %4429, label %4420
; <label>:4420
  %4421 = icmp eq i32 %4397, 3
  br i1 %4421, label %4429, label %4422
; <label>:4422
  %4423 = icmp eq i32 %4397, 4
  br i1 %4423, label %4429, label %4424
; <label>:4424
  %4425 = icmp eq i32 %4397, 5
  %4426 = select i1 %4425, float 0x3FF99374C0000000, float 0x3FFA58E220000000
  %4427 = select i1 %4425, float 0x3FFA58E220000000, float 0x3FFACB3300000000
  %4428 = select i1 %4425, float 0x3FFACB3300000000, float 0x3FFB018780000000
  br label %4429
; <label>:4429
  %4430 = phi float [ 0xBFFB2EFB20000000, %4401 ], [ 0xBFFB2EFB20000000, %4402 ], [ 0xBFF7A57A80000000, %4404 ], [ 0xBFF3AA64C0000000, %4406 ], [ 0xBFEBAC7100000000, %4408 ], [ 0x3FE07E7940000000, %4415 ], [ 0x3FEB1AFB80000000, %4416 ], [ 0x3FF22C3CA0000000, %4418 ], [ 0x3FF6154CA0000000, %4420 ], [ 0x3FF850B100000000, %4422 ], [ %4412, %4410 ], [ %4426, %4424 ]
  %4431 = phi float [ 0xBFFB2EFB20000000, %4401 ], [ 0xBFF7A57A80000000, %4402 ], [ 0xBFF3AA64C0000000, %4404 ], [ 0xBFEBAC7100000000, %4406 ], [ 0xBFDCAC0840000000, %4408 ], [ 0x3FEB1AFB80000000, %4415 ], [ 0x3FF22C3CA0000000, %4416 ], [ 0x3FF6154CA0000000, %4418 ], [ 0x3FF850B100000000, %4420 ], [ 0x3FF99374C0000000, %4422 ], [ %4413, %4410 ], [ %4427, %4424 ]
  %4432 = phi float [ 0xBFF7A57A80000000, %4401 ], [ 0xBFF3AA64C0000000, %4402 ], [ 0xBFEBAC7100000000, %4404 ], [ 0xBFDCAC0840000000, %4406 ], [ 0x3F75379FA0000000, %4408 ], [ 0x3FF22C3CA0000000, %4415 ], [ 0x3FF6154CA0000000, %4416 ], [ 0x3FF850B100000000, %4418 ], [ 0x3FF99374C0000000, %4420 ], [ 0x3FFA58E220000000, %4422 ], [ %4414, %4410 ], [ %4428, %4424 ]
  %4433 = fmul float %4430, 5.000000e-01
  %4434 = call float @dx.op.tertiary.f32(i32 46, float -1.000000e+00, float %4431, float %4433), !dx.precise !23
  %4435 = call float @dx.op.tertiary.f32(i32 46, float 5.000000e-01, float %4432, float %4434), !dx.precise !23
  %4436 = fsub float -0.000000e+00, %4430
  %4437 = call float @dx.op.tertiary.f32(i32 46, float 1.000000e+00, float %4431, float %4436), !dx.precise !23
  %4438 = call float @dx.op.tertiary.f32(i32 46, float 0.000000e+00, float %4432, float %4437), !dx.precise !23
  %4439 = call float @dx.op.tertiary.f32(i32 46, float 5.000000e-01, float %4431, float %4433), !dx.precise !23
  %4440 = call float @dx.op.tertiary.f32(i32 46, float 0.000000e+00, float %4432, float %4439), !dx.precise !23
  %4441 = fmul float %4399, %4399
  %4442 = call float @dx.op.dot3.f32(i32 55, float %4441, float %4399, float 1.000000e+00, float %4435, float %4438, float %4440), !dx.precise !23
  br label %4447
; <label>:4443
  %4444 = fadd float %4381, 0xC008051280000000
  %4445 = fmul float %4444, 0x3FA47AE140000000
  %4446 = fadd float %4445, 0x3FFAE65D40000000
  br label %4447
; <label>:4447
  %4448 = phi float [ %4442, %4429 ], [ %4446, %4443 ], [ 0xBFFB2EFB20000000, %4377 ]
  %4449 = fmul float %4448, 0x400A934F00000000
  %4450 = call float @dx.op.unary.f32(i32 21, float %4449), !dx.precise !23
  %4451 = fcmp ogt float %3273, 0.000000e+00
  %4452 = select i1 %4451, float %3273, float 0x3F10000000000000
  %4453 = call float @dx.op.unary.f32(i32 23, float %4452), !dx.precise !23
  %4454 = fmul float %4453, 0x3FD3441360000000
  %4455 = fcmp ugt float %4454, 0xC004533280000000
  br i1 %4455, label %4456, label %4520
; <label>:4456
  %4457 = fcmp olt float %4454, 0x4008051280000000
  br i1 %4457, label %4458, label %4516
; <label>:4458
  %4459 = fcmp olt float %4454, 0x3FE5CCBA40000000
  br i1 %4459, label %4460, label %4464
; <label>:4460
  %4461 = fadd float %4454, 0x4004533280000000
  %4462 = fmul float %4461, 7.000000e+00
  %4463 = fdiv float %4462, 0x4009C66100000000
  br label %4468
; <label>:4464
  %4465 = fadd float %4454, 0xBFE5CCBA40000000
  %4466 = fmul float %4465, 7.000000e+00
  %4467 = fdiv float %4466, 0x400291E400000000
  br label %4468
; <label>:4468
  %4469 = phi float [ %4463, %4460 ], [ %4467, %4464 ]
  %4470 = fptosi float %4469 to i32
  %4471 = sitofp i32 %4470 to float
  %4472 = fsub float %4469, %4471
  %4473 = icmp eq i32 %4470, 0
  br i1 %4459, label %4474, label %4488
; <label>:4474
  br i1 %4473, label %4502, label %4475
; <label>:4475
  %4476 = icmp eq i32 %4470, 1
  br i1 %4476, label %4502, label %4477
; <label>:4477
  %4478 = icmp eq i32 %4470, 2
  br i1 %4478, label %4502, label %4479
; <label>:4479
  %4480 = icmp eq i32 %4470, 3
  br i1 %4480, label %4502, label %4481
; <label>:4481
  %4482 = icmp eq i32 %4470, 4
  br i1 %4482, label %4502, label %4483
; <label>:4483
  %4484 = icmp eq i32 %4470, 5
  %4485 = select i1 %4484, float 0xBFDCAC0840000000, float 0x3F75379FA0000000
  %4486 = select i1 %4484, float 0x3F75379FA0000000, float 0x3FDCDEF440000000
  %4487 = select i1 %4484, float 0x3FDCDEF440000000, float 0x3FED29FAC0000000
  br label %4502
; <label>:4488
  br i1 %4473, label %4502, label %4489
; <label>:4489
  %4490 = icmp eq i32 %4470, 1
  br i1 %4490, label %4502, label %4491
; <label>:4491
  %4492 = icmp eq i32 %4470, 2
  br i1 %4492, label %4502, label %4493
; <label>:4493
  %4494 = icmp eq i32 %4470, 3
  br i1 %4494, label %4502, label %4495
; <label>:4495
  %4496 = icmp eq i32 %4470, 4
  br i1 %4496, label %4502, label %4497
; <label>:4497
  %4498 = icmp eq i32 %4470, 5
  %4499 = select i1 %4498, float 0x3FF99374C0000000, float 0x3FFA58E220000000
  %4500 = select i1 %4498, float 0x3FFA58E220000000, float 0x3FFACB3300000000
  %4501 = select i1 %4498, float 0x3FFACB3300000000, float 0x3FFB018780000000
  br label %4502
; <label>:4502
  %4503 = phi float [ 0xBFFB2EFB20000000, %4474 ], [ 0xBFFB2EFB20000000, %4475 ], [ 0xBFF7A57A80000000, %4477 ], [ 0xBFF3AA64C0000000, %4479 ], [ 0xBFEBAC7100000000, %4481 ], [ 0x3FE07E7940000000, %4488 ], [ 0x3FEB1AFB80000000, %4489 ], [ 0x3FF22C3CA0000000, %4491 ], [ 0x3FF6154CA0000000, %4493 ], [ 0x3FF850B100000000, %4495 ], [ %4485, %4483 ], [ %4499, %4497 ]
  %4504 = phi float [ 0xBFFB2EFB20000000, %4474 ], [ 0xBFF7A57A80000000, %4475 ], [ 0xBFF3AA64C0000000, %4477 ], [ 0xBFEBAC7100000000, %4479 ], [ 0xBFDCAC0840000000, %4481 ], [ 0x3FEB1AFB80000000, %4488 ], [ 0x3FF22C3CA0000000, %4489 ], [ 0x3FF6154CA0000000, %4491 ], [ 0x3FF850B100000000, %4493 ], [ 0x3FF99374C0000000, %4495 ], [ %4486, %4483 ], [ %4500, %4497 ]
  %4505 = phi float [ 0xBFF7A57A80000000, %4474 ], [ 0xBFF3AA64C0000000, %4475 ], [ 0xBFEBAC7100000000, %4477 ], [ 0xBFDCAC0840000000, %4479 ], [ 0x3F75379FA0000000, %4481 ], [ 0x3FF22C3CA0000000, %4488 ], [ 0x3FF6154CA0000000, %4489 ], [ 0x3FF850B100000000, %4491 ], [ 0x3FF99374C0000000, %4493 ], [ 0x3FFA58E220000000, %4495 ], [ %4487, %4483 ], [ %4501, %4497 ]
  %4506 = fmul float %4503, 5.000000e-01
  %4507 = call float @dx.op.tertiary.f32(i32 46, float -1.000000e+00, float %4504, float %4506), !dx.precise !23
  %4508 = call float @dx.op.tertiary.f32(i32 46, float 5.000000e-01, float %4505, float %4507), !dx.precise !23
  %4509 = fsub float -0.000000e+00, %4503
  %4510 = call float @dx.op.tertiary.f32(i32 46, float 1.000000e+00, float %4504, float %4509), !dx.precise !23
  %4511 = call float @dx.op.tertiary.f32(i32 46, float 0.000000e+00, float %4505, float %4510), !dx.precise !23
  %4512 = call float @dx.op.tertiary.f32(i32 46, float 5.000000e-01, float %4504, float %4506), !dx.precise !23
  %4513 = call float @dx.op.tertiary.f32(i32 46, float 0.000000e+00, float %4505, float %4512), !dx.precise !23
  %4514 = fmul float %4472, %4472
  %4515 = call float @dx.op.dot3.f32(i32 55, float %4514, float %4472, float 1.000000e+00, float %4508, float %4511, float %4513), !dx.precise !23
  br label %4520
; <label>:4516
  %4517 = fadd float %4454, 0xC008051280000000
  %4518 = fmul float %4517, 0x3FA47AE140000000
  %4519 = fadd float %4518, 0x3FFAE65D40000000
  br label %4520
; <label>:4520
  %4521 = phi float [ %4515, %4502 ], [ %4519, %4516 ], [ 0xBFFB2EFB20000000, %4447 ]
  %4522 = fmul float %4521, 0x400A934F00000000
  %4523 = call float @dx.op.unary.f32(i32 21, float %4522), !dx.precise !23
  %4524 = fcmp ogt float %3274, 0.000000e+00
  %4525 = select i1 %4524, float %3274, float 0x3F10000000000000
  %4526 = call float @dx.op.unary.f32(i32 23, float %4525), !dx.precise !23
  %4527 = fmul float %4526, 0x3FD3441360000000
  %4528 = fcmp ugt float %4527, 0xC004533280000000
  br i1 %4528, label %4529, label %4593
; <label>:4529
  %4530 = fcmp olt float %4527, 0x4008051280000000
  br i1 %4530, label %4531, label %4589
; <label>:4531
  %4532 = fcmp olt float %4527, 0x3FE5CCBA40000000
  br i1 %4532, label %4533, label %4537
; <label>:4533
  %4534 = fadd float %4527, 0x4004533280000000
  %4535 = fmul float %4534, 7.000000e+00
  %4536 = fdiv float %4535, 0x4009C66100000000
  br label %4541
; <label>:4537
  %4538 = fadd float %4527, 0xBFE5CCBA40000000
  %4539 = fmul float %4538, 7.000000e+00
  %4540 = fdiv float %4539, 0x400291E400000000
  br label %4541
; <label>:4541
  %4542 = phi float [ %4536, %4533 ], [ %4540, %4537 ]
  %4543 = fptosi float %4542 to i32
  %4544 = sitofp i32 %4543 to float
  %4545 = fsub float %4542, %4544
  %4546 = icmp eq i32 %4543, 0
  br i1 %4532, label %4547, label %4561
; <label>:4547
  br i1 %4546, label %4575, label %4548
; <label>:4548
  %4549 = icmp eq i32 %4543, 1
  br i1 %4549, label %4575, label %4550
; <label>:4550
  %4551 = icmp eq i32 %4543, 2
  br i1 %4551, label %4575, label %4552
; <label>:4552
  %4553 = icmp eq i32 %4543, 3
  br i1 %4553, label %4575, label %4554
; <label>:4554
  %4555 = icmp eq i32 %4543, 4
  br i1 %4555, label %4575, label %4556
; <label>:4556
  %4557 = icmp eq i32 %4543, 5
  %4558 = select i1 %4557, float 0xBFDCAC0840000000, float 0x3F75379FA0000000
  %4559 = select i1 %4557, float 0x3F75379FA0000000, float 0x3FDCDEF440000000
  %4560 = select i1 %4557, float 0x3FDCDEF440000000, float 0x3FED29FAC0000000
  br label %4575
; <label>:4561
  br i1 %4546, label %4575, label %4562
; <label>:4562
  %4563 = icmp eq i32 %4543, 1
  br i1 %4563, label %4575, label %4564
; <label>:4564
  %4565 = icmp eq i32 %4543, 2
  br i1 %4565, label %4575, label %4566
; <label>:4566
  %4567 = icmp eq i32 %4543, 3
  br i1 %4567, label %4575, label %4568
; <label>:4568
  %4569 = icmp eq i32 %4543, 4
  br i1 %4569, label %4575, label %4570
; <label>:4570
  %4571 = icmp eq i32 %4543, 5
  %4572 = select i1 %4571, float 0x3FF99374C0000000, float 0x3FFA58E220000000
  %4573 = select i1 %4571, float 0x3FFA58E220000000, float 0x3FFACB3300000000
  %4574 = select i1 %4571, float 0x3FFACB3300000000, float 0x3FFB018780000000
  br label %4575
; <label>:4575
  %4576 = phi float [ 0xBFFB2EFB20000000, %4547 ], [ 0xBFFB2EFB20000000, %4548 ], [ 0xBFF7A57A80000000, %4550 ], [ 0xBFF3AA64C0000000, %4552 ], [ 0xBFEBAC7100000000, %4554 ], [ 0x3FE07E7940000000, %4561 ], [ 0x3FEB1AFB80000000, %4562 ], [ 0x3FF22C3CA0000000, %4564 ], [ 0x3FF6154CA0000000, %4566 ], [ 0x3FF850B100000000, %4568 ], [ %4558, %4556 ], [ %4572, %4570 ]
  %4577 = phi float [ 0xBFFB2EFB20000000, %4547 ], [ 0xBFF7A57A80000000, %4548 ], [ 0xBFF3AA64C0000000, %4550 ], [ 0xBFEBAC7100000000, %4552 ], [ 0xBFDCAC0840000000, %4554 ], [ 0x3FEB1AFB80000000, %4561 ], [ 0x3FF22C3CA0000000, %4562 ], [ 0x3FF6154CA0000000, %4564 ], [ 0x3FF850B100000000, %4566 ], [ 0x3FF99374C0000000, %4568 ], [ %4559, %4556 ], [ %4573, %4570 ]
  %4578 = phi float [ 0xBFF7A57A80000000, %4547 ], [ 0xBFF3AA64C0000000, %4548 ], [ 0xBFEBAC7100000000, %4550 ], [ 0xBFDCAC0840000000, %4552 ], [ 0x3F75379FA0000000, %4554 ], [ 0x3FF22C3CA0000000, %4561 ], [ 0x3FF6154CA0000000, %4562 ], [ 0x3FF850B100000000, %4564 ], [ 0x3FF99374C0000000, %4566 ], [ 0x3FFA58E220000000, %4568 ], [ %4560, %4556 ], [ %4574, %4570 ]
  %4579 = fmul float %4576, 5.000000e-01
  %4580 = call float @dx.op.tertiary.f32(i32 46, float -1.000000e+00, float %4577, float %4579), !dx.precise !23
  %4581 = call float @dx.op.tertiary.f32(i32 46, float 5.000000e-01, float %4578, float %4580), !dx.precise !23
  %4582 = fsub float -0.000000e+00, %4576
  %4583 = call float @dx.op.tertiary.f32(i32 46, float 1.000000e+00, float %4577, float %4582), !dx.precise !23
  %4584 = call float @dx.op.tertiary.f32(i32 46, float 0.000000e+00, float %4578, float %4583), !dx.precise !23
  %4585 = call float @dx.op.tertiary.f32(i32 46, float 5.000000e-01, float %4577, float %4579), !dx.precise !23
  %4586 = call float @dx.op.tertiary.f32(i32 46, float 0.000000e+00, float %4578, float %4585), !dx.precise !23
  %4587 = fmul float %4545, %4545
  %4588 = call float @dx.op.dot3.f32(i32 55, float %4587, float %4545, float 1.000000e+00, float %4581, float %4584, float %4586), !dx.precise !23
  br label %4593
; <label>:4589
  %4590 = fadd float %4527, 0xC008051280000000
  %4591 = fmul float %4590, 0x3FA47AE140000000
  %4592 = fadd float %4591, 0x3FFAE65D40000000
  br label %4593
; <label>:4593
  %4594 = phi float [ %4588, %4575 ], [ %4592, %4589 ], [ 0xBFFB2EFB20000000, %4520 ]
  %4595 = fmul float %4594, 0x400A934F00000000
  %4596 = call float @dx.op.unary.f32(i32 21, float %4595), !dx.precise !23
  br i1 %220, label %4597, label %4689
; <label>:4597
  %4598 = call float @dx.op.dot3.f32(i32 55, float %3272, float %3273, float %3274, float 0x3FD16C3200000000, float 0x3FE59213E0000000, float 0x3FAB7D3140000000), !dx.precise !23
  %4599 = fcmp ogt float %4598, 0.000000e+00
  %4600 = select i1 %4599, float %4598, float 0x3F10000000000000
  %4601 = call float @dx.op.unary.f32(i32 23, float %4600), !dx.precise !23
  %4602 = fmul float %4601, 0x3FD3441360000000
  %4603 = fcmp ugt float %4602, 0xC004533280000000
  br i1 %4603, label %4604, label %4668
; <label>:4604
  %4605 = fcmp olt float %4602, 0x4008051280000000
  br i1 %4605, label %4606, label %4664
; <label>:4606
  %4607 = fcmp olt float %4602, 0x3FE5CCBA40000000
  br i1 %4607, label %4608, label %4612
; <label>:4608
  %4609 = fadd float %4602, 0x4004533280000000
  %4610 = fmul float %4609, 7.000000e+00
  %4611 = fdiv float %4610, 0x4009C66100000000
  br label %4616
; <label>:4612
  %4613 = fadd float %4602, 0xBFE5CCBA40000000
  %4614 = fmul float %4613, 7.000000e+00
  %4615 = fdiv float %4614, 0x400291E400000000
  br label %4616
; <label>:4616
  %4617 = phi float [ %4611, %4608 ], [ %4615, %4612 ]
  %4618 = fptosi float %4617 to i32
  %4619 = sitofp i32 %4618 to float
  %4620 = fsub float %4617, %4619
  %4621 = icmp eq i32 %4618, 0
  br i1 %4607, label %4622, label %4636
; <label>:4622
  br i1 %4621, label %4650, label %4623
; <label>:4623
  %4624 = icmp eq i32 %4618, 1
  br i1 %4624, label %4650, label %4625
; <label>:4625
  %4626 = icmp eq i32 %4618, 2
  br i1 %4626, label %4650, label %4627
; <label>:4627
  %4628 = icmp eq i32 %4618, 3
  br i1 %4628, label %4650, label %4629
; <label>:4629
  %4630 = icmp eq i32 %4618, 4
  br i1 %4630, label %4650, label %4631
; <label>:4631
  %4632 = icmp eq i32 %4618, 5
  %4633 = select i1 %4632, float 0xBFDCAC0840000000, float 0x3F75379FA0000000
  %4634 = select i1 %4632, float 0x3F75379FA0000000, float 0x3FDCDEF440000000
  %4635 = select i1 %4632, float 0x3FDCDEF440000000, float 0x3FED29FAC0000000
  br label %4650
; <label>:4636
  br i1 %4621, label %4650, label %4637
; <label>:4637
  %4638 = icmp eq i32 %4618, 1
  br i1 %4638, label %4650, label %4639
; <label>:4639
  %4640 = icmp eq i32 %4618, 2
  br i1 %4640, label %4650, label %4641
; <label>:4641
  %4642 = icmp eq i32 %4618, 3
  br i1 %4642, label %4650, label %4643
; <label>:4643
  %4644 = icmp eq i32 %4618, 4
  br i1 %4644, label %4650, label %4645
; <label>:4645
  %4646 = icmp eq i32 %4618, 5
  %4647 = select i1 %4646, float 0x3FF99374C0000000, float 0x3FFA58E220000000
  %4648 = select i1 %4646, float 0x3FFA58E220000000, float 0x3FFACB3300000000
  %4649 = select i1 %4646, float 0x3FFACB3300000000, float 0x3FFB018780000000
  br label %4650
; <label>:4650
  %4651 = phi float [ 0xBFFB2EFB20000000, %4622 ], [ 0xBFFB2EFB20000000, %4623 ], [ 0xBFF7A57A80000000, %4625 ], [ 0xBFF3AA64C0000000, %4627 ], [ 0xBFEBAC7100000000, %4629 ], [ 0x3FE07E7940000000, %4636 ], [ 0x3FEB1AFB80000000, %4637 ], [ 0x3FF22C3CA0000000, %4639 ], [ 0x3FF6154CA0000000, %4641 ], [ 0x3FF850B100000000, %4643 ], [ %4633, %4631 ], [ %4647, %4645 ]
  %4652 = phi float [ 0xBFFB2EFB20000000, %4622 ], [ 0xBFF7A57A80000000, %4623 ], [ 0xBFF3AA64C0000000, %4625 ], [ 0xBFEBAC7100000000, %4627 ], [ 0xBFDCAC0840000000, %4629 ], [ 0x3FEB1AFB80000000, %4636 ], [ 0x3FF22C3CA0000000, %4637 ], [ 0x3FF6154CA0000000, %4639 ], [ 0x3FF850B100000000, %4641 ], [ 0x3FF99374C0000000, %4643 ], [ %4634, %4631 ], [ %4648, %4645 ]
  %4653 = phi float [ 0xBFF7A57A80000000, %4622 ], [ 0xBFF3AA64C0000000, %4623 ], [ 0xBFEBAC7100000000, %4625 ], [ 0xBFDCAC0840000000, %4627 ], [ 0x3F75379FA0000000, %4629 ], [ 0x3FF22C3CA0000000, %4636 ], [ 0x3FF6154CA0000000, %4637 ], [ 0x3FF850B100000000, %4639 ], [ 0x3FF99374C0000000, %4641 ], [ 0x3FFA58E220000000, %4643 ], [ %4635, %4631 ], [ %4649, %4645 ]
  %4654 = fmul float %4651, 5.000000e-01
  %4655 = call float @dx.op.tertiary.f32(i32 46, float -1.000000e+00, float %4652, float %4654), !dx.precise !23
  %4656 = call float @dx.op.tertiary.f32(i32 46, float 5.000000e-01, float %4653, float %4655), !dx.precise !23
  %4657 = fsub float -0.000000e+00, %4651
  %4658 = call float @dx.op.tertiary.f32(i32 46, float 1.000000e+00, float %4652, float %4657), !dx.precise !23
  %4659 = call float @dx.op.tertiary.f32(i32 46, float 0.000000e+00, float %4653, float %4658), !dx.precise !23
  %4660 = call float @dx.op.tertiary.f32(i32 46, float 5.000000e-01, float %4652, float %4654), !dx.precise !23
  %4661 = call float @dx.op.tertiary.f32(i32 46, float 0.000000e+00, float %4653, float %4660), !dx.precise !23
  %4662 = fmul float %4620, %4620
  %4663 = call float @dx.op.dot3.f32(i32 55, float %4662, float %4620, float 1.000000e+00, float %4656, float %4659, float %4661), !dx.precise !23
  br label %4668
; <label>:4664
  %4665 = fadd float %4602, 0xC008051280000000
  %4666 = fmul float %4665, 0x3FA47AE140000000
  %4667 = fadd float %4666, 0x3FFAE65D40000000
  br label %4668
; <label>:4668
  %4669 = phi float [ %4663, %4650 ], [ %4667, %4664 ], [ 0xBFFB2EFB20000000, %4597 ]
  %4670 = fmul float %4669, 0x400A934F00000000
  %4671 = call float @dx.op.unary.f32(i32 21, float %4670), !dx.precise !23
  %4672 = call float @dx.op.binary.f32(i32 35, float %4598, float 0x3E45798EE0000000), !dx.precise !23
  %4673 = fdiv float %4671, %4672
  %4674 = fmul float %3272, %4673
  %4675 = fmul float %3273, %4673
  %4676 = fmul float %3274, %4673
  %4677 = fsub float %4674, %4450
  %4678 = fsub float %4675, %4523
  %4679 = fsub float %4676, %4596
  %4680 = fmul float %223, %4677
  %4681 = fmul float %223, %4678
  %4682 = fmul float %223, %4679
  %4683 = fadd float %4450, %4680
  %4684 = fadd float %4523, %4681
  %4685 = fadd float %4596, %4682
  %4686 = call float @dx.op.binary.f32(i32 35, float 0x3F947AE140000000, float %4683), !dx.precise !23
  %4687 = call float @dx.op.binary.f32(i32 35, float 0x3F947AE140000000, float %4684), !dx.precise !23
  %4688 = call float @dx.op.binary.f32(i32 35, float 0x3F947AE140000000, float %4685), !dx.precise !23
  br label %4689
; <label>:4689
  %4690 = phi float [ %4686, %4668 ], [ %4450, %4593 ]
  %4691 = phi float [ %4687, %4668 ], [ %4523, %4593 ]
  %4692 = phi float [ %4688, %4668 ], [ %4596, %4593 ]
  %4693 = fcmp ogt float %232, 0.000000e+00
  br i1 %4693, label %4694, label %4895
; <label>:4694
  %4695 = fmul float %4690, 0x3FE532D320000000
  %4696 = call float @dx.op.tertiary.f32(i32 46, float 0x3FC1270CC0000000, float %4691, float %4695), !dx.precise !23
  %4697 = call float @dx.op.tertiary.f32(i32 46, float 0x3FC3FDF540000000, float %4692, float %4696), !dx.precise !23
  %4698 = fmul float %4690, 0x3FD16C3200000000
  %4699 = call float @dx.op.tertiary.f32(i32 46, float 0x3FE59213E0000000, float %4691, float %4698), !dx.precise !23
  %4700 = call float @dx.op.tertiary.f32(i32 46, float 0x3FAB7D3140000000, float %4692, float %4699), !dx.precise !23
  %4701 = fmul float %4690, 0xBF76D571A0000000
  %4702 = call float @dx.op.tertiary.f32(i32 46, float 0x3F70A1FCE0000000, float %4691, float %4701), !dx.precise !23
  %4703 = call float @dx.op.tertiary.f32(i32 46, float 0x3FF02A5960000000, float %4692, float %4702), !dx.precise !23
  %4704 = fmul float %4697, 0x3FFB776740000000
  %4705 = call float @dx.op.tertiary.f32(i32 46, float 0xBFD6C34F60000000, float %4700, float %4704), !dx.precise !23
  %4706 = call float @dx.op.tertiary.f32(i32 46, float 0xBFD0372740000000, float %4703, float %4705), !dx.precise !23
  %4707 = fmul float %4697, 0xBFE5557A60000000
  %4708 = call float @dx.op.tertiary.f32(i32 46, float 0x3FF9DD1B60000000, float %4700, float %4707), !dx.precise !23
  %4709 = call float @dx.op.tertiary.f32(i32 46, float 0x3F9025A140000000, float %4703, float %4708), !dx.precise !23
  %4710 = fmul float %4697, 0x3F92102EC0000000
  %4711 = call float @dx.op.tertiary.f32(i32 46, float 0xBFA5E607A0000000, float %4700, float %4710), !dx.precise !23
  %4712 = call float @dx.op.tertiary.f32(i32 46, float 0x3FEE25B580000000, float %4703, float %4711), !dx.precise !23
  %4713 = fmul float %4706, 0x3FDA600000000000
  %4714 = call float @dx.op.tertiary.f32(i32 46, float 0x3FE0C40000000000, float %4709, float %4713), !dx.precise !23
  %4715 = call float @dx.op.tertiary.f32(i32 46, float 0x3FB0600000000000, float %4712, float %4714), !dx.precise !23
  %4716 = fmul float %4706, 0x3FC5580000000000
  %4717 = call float @dx.op.tertiary.f32(i32 46, float 0x3FE70E0000000000, float %4709, float %4716), !dx.precise !23
  %4718 = call float @dx.op.tertiary.f32(i32 46, float 0x3FBCE00000000000, float %4712, float %4717), !dx.precise !23
  %4719 = fmul float %4706, 0x3F98C00000000000
  %4720 = call float @dx.op.tertiary.f32(i32 46, float 0x3FB3500000000000, float %4709, float %4719), !dx.precise !23
  %4721 = call float @dx.op.tertiary.f32(i32 46, float 0x3FECD00000000000, float %4712, float %4720), !dx.precise !23
  %4722 = fmul float %4715, 0x4000AAAAA0000000
  %4723 = fmul float %4718, 0x4000AAAAA0000000
  %4724 = fmul float %4721, 0x4000AAAAA0000000
  %4725 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %4722), !dx.precise !23
  %4726 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %4723), !dx.precise !23
  %4727 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %4724), !dx.precise !23
  %4728 = call float @dx.op.binary.f32(i32 35, float %4725, float 0.000000e+00), !dx.precise !23
  %4729 = call float @dx.op.binary.f32(i32 35, float %4726, float 0.000000e+00), !dx.precise !23
  %4730 = call float @dx.op.binary.f32(i32 35, float %4727, float 0.000000e+00), !dx.precise !23
  %4731 = fmul float %4728, 0x3F1A36E2E0000000
  %4732 = fmul float %4729, 0x3F1A36E2E0000000
  %4733 = fmul float %4730, 0x3F1A36E2E0000000
  %4734 = call float @dx.op.unary.f32(i32 23, float %4731), !dx.precise !23
  %4735 = call float @dx.op.unary.f32(i32 23, float %4732), !dx.precise !23
  %4736 = call float @dx.op.unary.f32(i32 23, float %4733), !dx.precise !23
  %4737 = fmul float %4734, 0x3FC4640000000000
  %4738 = fmul float %4735, 0x3FC4640000000000
  %4739 = fmul float %4736, 0x3FC4640000000000
  %4740 = call float @dx.op.unary.f32(i32 21, float %4737), !dx.precise !23
  %4741 = call float @dx.op.unary.f32(i32 21, float %4738), !dx.precise !23
  %4742 = call float @dx.op.unary.f32(i32 21, float %4739), !dx.precise !23
  %4743 = fmul float %4740, 0x4032DA0000000000
  %4744 = fmul float %4741, 0x4032DA0000000000
  %4745 = fmul float %4742, 0x4032DA0000000000
  %4746 = fadd float %4743, 8.359375e-01
  %4747 = fadd float %4744, 8.359375e-01
  %4748 = fadd float %4745, 8.359375e-01
  %4749 = fmul float %4740, 1.868750e+01
  %4750 = fmul float %4741, 1.868750e+01
  %4751 = fmul float %4742, 1.868750e+01
  %4752 = fadd float %4749, 1.000000e+00
  %4753 = fadd float %4750, 1.000000e+00
  %4754 = fadd float %4751, 1.000000e+00
  %4755 = fdiv float %4746, %4752
  %4756 = fdiv float %4747, %4753
  %4757 = fdiv float %4748, %4754
  %4758 = call float @dx.op.unary.f32(i32 23, float %4755), !dx.precise !23
  %4759 = call float @dx.op.unary.f32(i32 23, float %4756), !dx.precise !23
  %4760 = call float @dx.op.unary.f32(i32 23, float %4757), !dx.precise !23
  %4761 = fmul float %4758, 7.884375e+01
  %4762 = fmul float %4759, 7.884375e+01
  %4763 = fmul float %4760, 7.884375e+01
  %4764 = call float @dx.op.unary.f32(i32 21, float %4761), !dx.precise !23
  %4765 = call float @dx.op.unary.f32(i32 21, float %4762), !dx.precise !23
  %4766 = call float @dx.op.unary.f32(i32 21, float %4763), !dx.precise !23
  %4767 = fmul float %4764, 5.000000e-01
  %4768 = call float @dx.op.tertiary.f32(i32 46, float 5.000000e-01, float %4765, float %4767), !dx.precise !23
  %4769 = call float @dx.op.tertiary.f32(i32 46, float 0.000000e+00, float %4766, float %4768), !dx.precise !23
  %4770 = fmul float %4764, 0x3FF9D20000000000
  %4771 = call float @dx.op.tertiary.f32(i32 46, float 0xC00A968000000000, float %4765, float %4770), !dx.precise !23
  %4772 = call float @dx.op.tertiary.f32(i32 46, float 0x3FFB5B0000000000, float %4766, float %4771), !dx.precise !23
  %4773 = fmul float %4764, 0x4011834000000000
  %4774 = call float @dx.op.tertiary.f32(i32 46, float 0xC010FB8000000000, float %4765, float %4773), !dx.precise !23
  %4775 = call float @dx.op.tertiary.f32(i32 46, float 0xBFC0F80000000000, float %4766, float %4774), !dx.precise !23
  %4776 = call float @dx.op.dot3.f32(i32 55, float %4690, float %4691, float %4692, float 0x3FD16C3200000000, float 0x3FE59213E0000000, float 0x3FAB7D3140000000), !dx.precise !23
  %4777 = call float @dx.op.binary.f32(i32 35, float 0x3E45798EE0000000, float %4776), !dx.precise !23
  %4778 = fdiv float %4777, 0x4013333340000000
  %4779 = call float @dx.op.unary.f32(i32 23, float %4778), !dx.precise !23
  %4780 = fsub float %242, %241
  %4781 = fsub float %4779, %241
  %4782 = fdiv float %4781, %4780
  %4783 = call float @dx.op.unary.f32(i32 7, float %4782), !dx.precise !23
  %4784 = fmul float %4783, 2.000000e+00
  %4785 = fsub float 3.000000e+00, %4784
  %4786 = fmul float %4783, %4785
  %4787 = fmul float %4783, %4786
  %4788 = fsub float %247, %246
  %4789 = fsub float %4779, %246
  %4790 = fdiv float %4789, %4788
  %4791 = call float @dx.op.unary.f32(i32 7, float %4790), !dx.precise !23
  %4792 = fmul float %4791, 2.000000e+00
  %4793 = fsub float 3.000000e+00, %4792
  %4794 = fmul float %4791, %4793
  %4795 = fmul float %4791, %4794
  %4796 = fsub float 1.000000e+00, %4795
  %4797 = fmul float %4787, %4796
  %4798 = fmul float %250, 0x3FD32E4120000000
  %4799 = fmul float %4772, %4772
  %4800 = fmul float %4775, %4775
  %4801 = fadd float %4799, %4800
  %4802 = call float @dx.op.unary.f32(i32 24, float %4801), !dx.precise !23
  %4803 = call float @dx.op.binary.f32(i32 35, float %4769, float %4798), !dx.precise !23
  %4804 = call float @dx.op.binary.f32(i32 35, float %4803, float 0x3F1A36E2E0000000), !dx.precise !23
  %4805 = fdiv float %4802, %4804
  %4806 = fsub float %237, %236
  %4807 = fsub float %4805, %236
  %4808 = fdiv float %4807, %4806
  %4809 = call float @dx.op.unary.f32(i32 7, float %4808), !dx.precise !23
  %4810 = fmul float %4809, 2.000000e+00
  %4811 = fsub float 3.000000e+00, %4810
  %4812 = fmul float %4809, %4811
  %4813 = fmul float %4809, %4812
  %4814 = fsub float 1.000000e+00, %4813
  %4815 = fmul float %232, %4797
  %4816 = fmul float %4815, %4814
  %4817 = fadd float %4816, 1.000000e+00
  %4818 = fmul float %4772, %4817
  %4819 = fmul float %4775, %4817
  %4820 = call float @dx.op.tertiary.f32(i32 46, float 0x3F81A19D60000000, float %4818, float %4769), !dx.precise !23
  %4821 = call float @dx.op.tertiary.f32(i32 46, float 0x3FBC6C7000000000, float %4819, float %4820), !dx.precise !23
  %4822 = call float @dx.op.tertiary.f32(i32 46, float 0xBF81A19D60000000, float %4818, float %4769), !dx.precise !23
  %4823 = call float @dx.op.tertiary.f32(i32 46, float 0xBFBC6C7000000000, float %4819, float %4822), !dx.precise !23
  %4824 = call float @dx.op.tertiary.f32(i32 46, float 0x3FE1EBC6E0000000, float %4818, float %4769), !dx.precise !23
  %4825 = call float @dx.op.tertiary.f32(i32 46, float 0xBFD48527E0000000, float %4819, float %4824), !dx.precise !23
  %4826 = call float @dx.op.unary.f32(i32 7, float %4821), !dx.precise !23
  %4827 = call float @dx.op.unary.f32(i32 7, float %4823), !dx.precise !23
  %4828 = call float @dx.op.unary.f32(i32 7, float %4825), !dx.precise !23
  %4829 = call float @dx.op.unary.f32(i32 23, float %4826), !dx.precise !23
  %4830 = call float @dx.op.unary.f32(i32 23, float %4827), !dx.precise !23
  %4831 = call float @dx.op.unary.f32(i32 23, float %4828), !dx.precise !23
  %4832 = fmul float %4829, 0x3F89F9B580000000
  %4833 = fmul float %4830, 0x3F89F9B580000000
  %4834 = fmul float %4831, 0x3F89F9B580000000
  %4835 = call float @dx.op.unary.f32(i32 21, float %4832), !dx.precise !23
  %4836 = call float @dx.op.unary.f32(i32 21, float %4833), !dx.precise !23
  %4837 = call float @dx.op.unary.f32(i32 21, float %4834), !dx.precise !23
  %4838 = fadd float %4835, -8.359375e-01
  %4839 = fadd float %4836, -8.359375e-01
  %4840 = fadd float %4837, -8.359375e-01
  %4841 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %4838), !dx.precise !23
  %4842 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %4839), !dx.precise !23
  %4843 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %4840), !dx.precise !23
  %4844 = fmul float %4835, 1.868750e+01
  %4845 = fmul float %4836, 1.868750e+01
  %4846 = fmul float %4837, 1.868750e+01
  %4847 = fsub float 0x4032DA0000000000, %4844
  %4848 = fsub float 0x4032DA0000000000, %4845
  %4849 = fsub float 0x4032DA0000000000, %4846
  %4850 = fdiv float %4841, %4847
  %4851 = fdiv float %4842, %4848
  %4852 = fdiv float %4843, %4849
  %4853 = call float @dx.op.unary.f32(i32 23, float %4850), !dx.precise !23
  %4854 = call float @dx.op.unary.f32(i32 23, float %4851), !dx.precise !23
  %4855 = call float @dx.op.unary.f32(i32 23, float %4852), !dx.precise !23
  %4856 = fmul float %4853, 0x40191C0D60000000
  %4857 = fmul float %4854, 0x40191C0D60000000
  %4858 = fmul float %4855, 0x40191C0D60000000
  %4859 = call float @dx.op.unary.f32(i32 21, float %4856), !dx.precise !23
  %4860 = call float @dx.op.unary.f32(i32 21, float %4857), !dx.precise !23
  %4861 = call float @dx.op.unary.f32(i32 21, float %4858), !dx.precise !23
  %4862 = fmul float %4859, 1.000000e+04
  %4863 = fmul float %4860, 1.000000e+04
  %4864 = fmul float %4861, 1.000000e+04
  %4865 = fmul float %4862, 0x400B7E2BA0000000
  %4866 = call float @dx.op.tertiary.f32(i32 46, float 0xC0040D36C0000000, float %4863, float %4865), !dx.precise !23
  %4867 = call float @dx.op.tertiary.f32(i32 46, float 0x3FB1E163C0000000, float %4864, float %4866), !dx.precise !23
  %4868 = fmul float %4862, 0xBFE9529260000000
  %4869 = call float @dx.op.tertiary.f32(i32 46, float 0x3FFFBCD3E0000000, float %4863, float %4868), !dx.precise !23
  %4870 = call float @dx.op.tertiary.f32(i32 46, float 0xBFC89C5520000000, float %4864, float %4869), !dx.precise !23
  %4871 = fmul float %4862, 0xBF9A929C40000000
  %4872 = call float @dx.op.tertiary.f32(i32 46, float 0xBFB95268C0000000, float %4863, float %4871), !dx.precise !23
  %4873 = call float @dx.op.tertiary.f32(i32 46, float 0x3FF1FF7100000000, float %4864, float %4872), !dx.precise !23
  %4874 = fmul float %4867, 0x3FE461F5E0000000
  %4875 = call float @dx.op.tertiary.f32(i32 46, float 0x3FC282CE80000000, float %4870, float %4874), !dx.precise !23
  %4876 = call float @dx.op.tertiary.f32(i32 46, float 0x3FC59DE440000000, float %4873, float %4875), !dx.precise !23
  %4877 = fmul float %4867, 0x3FD0D01480000000
  %4878 = call float @dx.op.tertiary.f32(i32 46, float 0x3FE5B22900000000, float %4870, float %4877), !dx.precise !23
  %4879 = call float @dx.op.tertiary.f32(i32 46, float 0x3FAE5CCB60000000, float %4873, float %4878), !dx.precise !23
  %4880 = fmul float %4867, 0.000000e+00
  %4881 = call float @dx.op.tertiary.f32(i32 46, float 0x3F9CBF1680000000, float %4870, float %4880), !dx.precise !23
  %4882 = call float @dx.op.tertiary.f32(i32 46, float 0x3FF0F9CB80000000, float %4873, float %4881), !dx.precise !23
  %4883 = fmul float %4876, 0x3FFA41A1C0000000
  %4884 = call float @dx.op.tertiary.f32(i32 46, float 0xBFD4C993C0000000, float %4879, float %4883), !dx.precise !23
  %4885 = call float @dx.op.tertiary.f32(i32 46, float 0xBFCE432A20000000, float %4882, float %4884), !dx.precise !23
  %4886 = fmul float %4876, 0xBFE53CB9E0000000
  %4887 = call float @dx.op.tertiary.f32(i32 46, float 0x3FF9D86600000000, float %4879, float %4886), !dx.precise !23
  %4888 = call float @dx.op.tertiary.f32(i32 46, float 0x3F91289380000000, float %4882, float %4887), !dx.precise !23
  %4889 = fmul float %4876, 0x3F8801A600000000
  %4890 = call float @dx.op.tertiary.f32(i32 46, float 0xBF80F76F00000000, float %4879, float %4889), !dx.precise !23
  %4891 = call float @dx.op.tertiary.f32(i32 46, float 0x3FEFA0EE40000000, float %4882, float %4890), !dx.precise !23
  %4892 = fdiv float %4885, 0x4000AAAAA0000000
  %4893 = fdiv float %4888, 0x4000AAAAA0000000
  %4894 = fdiv float %4891, 0x4000AAAAA0000000
  br label %4895
; <label>:4895
  %4896 = phi float [ %4892, %4694 ], [ %4690, %4689 ]
  %4897 = phi float [ %4893, %4694 ], [ %4691, %4689 ]
  %4898 = phi float [ %4894, %4694 ], [ %4692, %4689 ]
  %4899 = fadd float %4896, 0xBF947AE140000000
  %4900 = fadd float %4897, 0xBF947AE140000000
  %4901 = fadd float %4898, 0xBF947AE140000000
  %4902 = fdiv float %4899, 0x4047FD70A0000000
  %4903 = fdiv float %4900, 0x4047FD70A0000000
  %4904 = fdiv float %4901, 0x4047FD70A0000000
  %4905 = fmul float %4902, 0x3FE532D320000000
  %4906 = call float @dx.op.tertiary.f32(i32 46, float 0x3FC1270CC0000000, float %4903, float %4905), !dx.precise !23
  %4907 = call float @dx.op.tertiary.f32(i32 46, float 0x3FC3FDF540000000, float %4904, float %4906), !dx.precise !23
  %4908 = fmul float %4902, 0x3FD16C3200000000
  %4909 = call float @dx.op.tertiary.f32(i32 46, float 0x3FE59213E0000000, float %4903, float %4908), !dx.precise !23
  %4910 = call float @dx.op.tertiary.f32(i32 46, float 0x3FAB7D3140000000, float %4904, float %4909), !dx.precise !23
  %4911 = fmul float %4902, 0xBF76D571A0000000
  %4912 = call float @dx.op.tertiary.f32(i32 46, float 0x3F70A1FCE0000000, float %4903, float %4911), !dx.precise !23
  %4913 = call float @dx.op.tertiary.f32(i32 46, float 0x3FF02A5960000000, float %4904, float %4912), !dx.precise !23
  %4914 = fadd float %4907, %4910
  %4915 = fadd float %4914, %4913
  %4916 = fcmp oeq float %4915, 0.000000e+00
  %4917 = select i1 %4916, float 0x3DDB7CDFE0000000, float %4915
  %4918 = fdiv float %4907, %4917
  %4919 = fdiv float %4910, %4917
  %4920 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %4910), !dx.precise !23
  %4921 = call float @dx.op.unary.f32(i32 23, float %4920), !dx.precise !23
  %4922 = fmul float %214, %4921
  %4923 = call float @dx.op.unary.f32(i32 21, float %4922), !dx.precise !23
  %4924 = call float @dx.op.binary.f32(i32 35, float %4919, float 0x3DDB7CDFE0000000), !dx.precise !23
  %4925 = fdiv float 1.000000e+00, %4924
  %4926 = fmul float %4918, %4923
  %4927 = fmul float %4926, %4925
  %4928 = fsub float 1.000000e+00, %4918
  %4929 = fsub float %4928, %4919
  %4930 = fmul float %4929, %4923
  %4931 = fmul float %4930, %4925
  %4932 = fmul float %4927, 0x3FFA41A1C0000000
  %4933 = call float @dx.op.tertiary.f32(i32 46, float 0xBFD4C993C0000000, float %4923, float %4932), !dx.precise !23
  %4934 = call float @dx.op.tertiary.f32(i32 46, float 0xBFCE432A20000000, float %4931, float %4933), !dx.precise !23
  %4935 = fmul float %4927, 0xBFE53CB9E0000000
  %4936 = call float @dx.op.tertiary.f32(i32 46, float 0x3FF9D86600000000, float %4923, float %4935), !dx.precise !23
  %4937 = call float @dx.op.tertiary.f32(i32 46, float 0x3F91289380000000, float %4931, float %4936), !dx.precise !23
  %4938 = fmul float %4927, 0x3F8801A600000000
  %4939 = call float @dx.op.tertiary.f32(i32 46, float 0xBF80F76F00000000, float %4923, float %4938), !dx.precise !23
  %4940 = call float @dx.op.tertiary.f32(i32 46, float 0x3FEFA0EE40000000, float %4931, float %4939), !dx.precise !23
  %4941 = call float @dx.op.dot3.f32(i32 55, float %4934, float %4937, float %4940, float 0x3FD16C3200000000, float 0x3FE59213E0000000, float 0x3FAB7D3140000000), !dx.precise !23
  %4942 = fsub float %4934, %4941
  %4943 = fsub float %4937, %4941
  %4944 = fsub float %4940, %4941
  %4945 = fmul float %217, %4942
  %4946 = fmul float %217, %4943
  %4947 = fmul float %217, %4944
  %4948 = fadd float %4941, %4945
  %4949 = fadd float %4941, %4946
  %4950 = fadd float %4941, %4947
  %4951 = fmul float %4948, 0x3FE532D320000000
  %4952 = call float @dx.op.tertiary.f32(i32 46, float 0x3FC1270CC0000000, float %4949, float %4951), !dx.precise !23
  %4953 = call float @dx.op.tertiary.f32(i32 46, float 0x3FC3FDF540000000, float %4950, float %4952), !dx.precise !23
  %4954 = fmul float %4948, 0x3FD16C3200000000
  %4955 = call float @dx.op.tertiary.f32(i32 46, float 0x3FE59213E0000000, float %4949, float %4954), !dx.precise !23
  %4956 = call float @dx.op.tertiary.f32(i32 46, float 0x3FAB7D3140000000, float %4950, float %4955), !dx.precise !23
  %4957 = fmul float %4948, 0xBF76D571A0000000
  %4958 = call float @dx.op.tertiary.f32(i32 46, float 0x3F70A1FCE0000000, float %4949, float %4957), !dx.precise !23
  %4959 = call float @dx.op.tertiary.f32(i32 46, float 0x3FF02A5960000000, float %4950, float %4958), !dx.precise !23
  %4960 = fmul float %4953, 0x3FEF9756C0000000
  %4961 = call float @dx.op.tertiary.f32(i32 46, float 0xBF790A2F40000000, float %4956, float %4960), !dx.precise !23
  %4962 = call float @dx.op.tertiary.f32(i32 46, float 0x3F90560F00000000, float %4959, float %4961), !dx.precise !23
  %4963 = fmul float %4953, 0xBF7F1F7860000000
  %4964 = call float @dx.op.tertiary.f32(i32 46, float 0x3FF0079FE0000000, float %4956, float %4963), !dx.precise !23
  %4965 = call float @dx.op.tertiary.f32(i32 46, float 0x3F75D4F2A0000000, float %4959, float %4964), !dx.precise !23
  %4966 = fmul float %4953, 0x3F692BA920000000
  %4967 = call float @dx.op.tertiary.f32(i32 46, float 0xBF74DF80C0000000, float %4956, float %4966), !dx.precise !23
  %4968 = call float @dx.op.tertiary.f32(i32 46, float 0x3FF14E9060000000, float %4959, float %4967), !dx.precise !23
  %4969 = fmul float %4962, 0x4009ED81A0000000
  %4970 = call float @dx.op.tertiary.f32(i32 46, float 0xBFF8991F20000000, float %4965, float %4969), !dx.precise !23
  %4971 = call float @dx.op.tertiary.f32(i32 46, float 0xBFDFE93D20000000, float %4968, float %4970), !dx.precise !23
  %4972 = fmul float %4962, 0xBFEF040B40000000
  %4973 = call float @dx.op.tertiary.f32(i32 46, float 0x3FFE03F680000000, float %4965, float %4972), !dx.precise !23
  %4974 = call float @dx.op.tertiary.f32(i32 46, float 0x3FA546B460000000, float %4968, float %4973), !dx.precise !23
  %4975 = fmul float %4962, 0x3FAC7B8BC0000000
  %4976 = call float @dx.op.tertiary.f32(i32 46, float 0xBFCA1BEAC0000000, float %4965, float %4975), !dx.precise !23
  %4977 = call float @dx.op.tertiary.f32(i32 46, float 0x3FF0E95B00000000, float %4968, float %4976), !dx.precise !23
  %4978 = call float @dx.op.unary.f32(i32 7, float %4971), !dx.precise !23
  %4979 = call float @dx.op.unary.f32(i32 7, float %4974), !dx.precise !23
  %4980 = call float @dx.op.unary.f32(i32 7, float %4977), !dx.precise !23
  %4981 = fmul float %4978, 0x3FE39E7E60000000
  %4982 = call float @dx.op.tertiary.f32(i32 46, float 0x3FD5BABF40000000, float %4979, float %4981), !dx.precise !23
  %4983 = call float @dx.op.tertiary.f32(i32 46, float 0x3FA8421D80000000, float %4980, float %4982), !dx.precise !23
  %4984 = fmul float %4978, 0x3FB1F83740000000
  %4985 = call float @dx.op.tertiary.f32(i32 46, float 0x3FED52C560000000, float %4979, float %4984), !dx.precise !23
  %4986 = call float @dx.op.tertiary.f32(i32 46, float 0x3F8B8CF180000000, float %4980, float %4985), !dx.precise !23
  %4987 = fmul float %4978, 0x3F951C4100000000
  %4988 = call float @dx.op.tertiary.f32(i32 46, float 0x3FBC0CC3E0000000, float %4979, float %4987), !dx.precise !23
  %4989 = call float @dx.op.tertiary.f32(i32 46, float 0x3FEBD58560000000, float %4980, float %4988), !dx.precise !23
  br label %4990
; <label>:4990
  %4991 = phi float [ %2089, %2085 ], [ %2931, %2927 ], [ %4983, %4895 ], [ %4374, %4324 ]
  %4992 = phi float [ %2090, %2085 ], [ %2932, %2927 ], [ %4986, %4895 ], [ %4375, %4324 ]
  %4993 = phi float [ %2091, %2085 ], [ %2933, %2927 ], [ %4989, %4895 ], [ %4376, %4324 ]
  %4994 = fmul float %253, %4991
  %4995 = fmul float %253, %4992
  %4996 = fmul float %253, %4993
  %4997 = call i1 @dx.op.isSpecialFloat.f32(i32 10, float %4994)
  br i1 %4997, label %4998, label %5000
; <label>:4998
  %4999 = call float @dx.op.binary.f32(i32 35, float %4994, float 0.000000e+00), !dx.precise !23
  br label %5000
; <label>:5000
  %5001 = phi float [ %4999, %4998 ], [ 0.000000e+00, %4990 ]
  %5002 = call i1 @dx.op.isSpecialFloat.f32(i32 10, float %4995)
  br i1 %5002, label %5003, label %5005
; <label>:5003
  %5004 = call float @dx.op.binary.f32(i32 35, float %4995, float 0.000000e+00), !dx.precise !23
  br label %5005
; <label>:5005
  %5006 = phi float [ %5004, %5003 ], [ 0.000000e+00, %5000 ]
  %5007 = call i1 @dx.op.isSpecialFloat.f32(i32 10, float %4996)
  br i1 %5007, label %5008, label %5010
; <label>:5008
  %5009 = call float @dx.op.binary.f32(i32 35, float %4996, float 0.000000e+00), !dx.precise !23
  br label %5010
; <label>:5010
  %5011 = phi float [ %5009, %5008 ], [ 0.000000e+00, %5005 ]
  call void @dx.op.storeOutput.f32(i32 5, i32 0, i32 0, i8 0, float %5001)
  call void @dx.op.storeOutput.f32(i32 5, i32 0, i32 0, i8 1, float %5006)
  call void @dx.op.storeOutput.f32(i32 5, i32 0, i32 0, i8 2, float %5011)
  call void @dx.op.storeOutput.f32(i32 5, i32 0, i32 0, i8 3, float 1.000000e+00)
  ret void
}
