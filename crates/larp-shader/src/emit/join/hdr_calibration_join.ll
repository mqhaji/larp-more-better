; dxc 1.10(5607-b6a4228f)(1.10.2611.19) | -T ps_6_0 -E main -HV 2021 -O3 -Gis
; src-fnv1a64: 3fc64736164f2a44
; LarpHdrConfig                     cbuffer      NA          NA     CB0   cb13,space50     1
; b_params                          texture    byte         r/o      T0             t0     1
define void @main() {
  %1 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 0, i32 0, i32 0, i1 false)
  %2 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 2, i32 0, i32 13, i1 false)
  %3 = call float @dx.op.loadInput.f32(i32 4, i32 0, i32 0, i8 0, i32 undef), !dx.precise !20
  %4 = call float @dx.op.loadInput.f32(i32 4, i32 0, i32 0, i8 1, i32 undef), !dx.precise !20
  %5 = call float @dx.op.loadInput.f32(i32 4, i32 0, i32 0, i8 2, i32 undef), !dx.precise !20
  %6 = fmul float %3, 0x3FDA649C60000000
  %7 = call float @dx.op.tertiary.f32(i32 46, float 0x3FD6E2A960000000, float %4, float %6), !dx.precise !20
  %8 = call float @dx.op.tertiary.f32(i32 46, float 0x3FC719FEA0000000, float %5, float %7), !dx.precise !20
  %9 = fmul float %3, 0x3FCB37C140000000
  %10 = call float @dx.op.tertiary.f32(i32 46, float 0x3FE6E2A960000000, float %4, float %9), !dx.precise !20
  %11 = call float @dx.op.tertiary.f32(i32 46, float 0x3FB27B3220000000, float %5, float %10), !dx.precise !20
  %12 = fmul float %3, 0x3F93CB7540000000
  %13 = call float @dx.op.tertiary.f32(i32 46, float 0x3FBE838CA0000000, float %4, float %12), !dx.precise !20
  %14 = call float @dx.op.tertiary.f32(i32 46, float 0x3FEE6AC260000000, float %5, float %13), !dx.precise !20
  %15 = fmul float %8, 0x3FF0355F00000000
  %16 = call float @dx.op.tertiary.f32(i32 46, float 0x3F7901E1A0000000, float %11, float %15), !dx.precise !20
  %17 = call float @dx.op.tertiary.f32(i32 46, float 0xBF8EA91DA0000000, float %14, float %16), !dx.precise !20
  %18 = fmul float %8, 0x3F7F882DE0000000
  %19 = call float @dx.op.tertiary.f32(i32 46, float 0x3FEFF0F7C0000000, float %11, float %18), !dx.precise !20
  %20 = call float @dx.op.tertiary.f32(i32 46, float 0xBF749C7740000000, float %14, float %19), !dx.precise !20
  %21 = fmul float %8, 0xBF6746A8C0000000
  %22 = call float @dx.op.tertiary.f32(i32 46, float 0x3F7330BF00000000, float %11, float %21), !dx.precise !20
  %23 = call float @dx.op.tertiary.f32(i32 46, float 0x3FED958FC0000000, float %14, float %22), !dx.precise !20
  %24 = fmul float %17, 0x3FF0CC06A0000000
  %25 = call float @dx.op.tertiary.f32(i32 46, float 0.000000e+00, float %20, float %24), !dx.precise !20
  %26 = call float @dx.op.tertiary.f32(i32 46, float 0xBF198E1300000000, float %23, float %25), !dx.precise !20
  %27 = fmul float %17, 0xBFDFBCE000000000
  %28 = call float @dx.op.tertiary.f32(i32 46, float 0x3FF5F91720000000, float %20, float %27), !dx.precise !20
  %29 = call float @dx.op.tertiary.f32(i32 46, float 0x3FB9264240000000, float %23, float %28), !dx.precise !20
  %30 = fmul float %17, 0.000000e+00
  %31 = call float @dx.op.tertiary.f32(i32 46, float 0.000000e+00, float %20, float %30), !dx.precise !20
  %32 = call float @dx.op.tertiary.f32(i32 46, float 0x3FEFB85620000000, float %23, float %31), !dx.precise !20
  %33 = call %dx.types.ResRet.i32 @dx.op.bufferLoad.i32(i32 68, %dx.types.Handle %1, i32 288, i32 undef)
  %34 = extractvalue %dx.types.ResRet.i32 %33, 0
  %35 = bitcast i32 %34 to float
  %36 = call i1 @dx.op.isSpecialFloat.f32(i32 10, float %35)
  %37 = fcmp ogt float %35, 0.000000e+00
  %38 = and i1 %36, %37
  %39 = select i1 %38, float %35, float 0x3FEF652BE0000000
  %40 = call %dx.types.ResRet.i32 @dx.op.bufferLoad.i32(i32 68, %dx.types.Handle %1, i32 308, i32 undef)
  %41 = extractvalue %dx.types.ResRet.i32 %40, 0
  %42 = bitcast i32 %41 to float
  %43 = call %dx.types.ResRet.i32 @dx.op.bufferLoad.i32(i32 68, %dx.types.Handle %1, i32 316, i32 undef)
  %44 = extractvalue %dx.types.ResRet.i32 %43, 0
  %45 = icmp ne i32 %44, 0
  %46 = call %dx.types.ResRet.i32 @dx.op.bufferLoad.i32(i32 68, %dx.types.Handle %1, i32 284, i32 undef)
  %47 = extractvalue %dx.types.ResRet.i32 %46, 0
  %48 = bitcast i32 %47 to float
  %49 = call %dx.types.ResRet.i32 @dx.op.bufferLoad.i32(i32 68, %dx.types.Handle %1, i32 320, i32 undef)
  %50 = extractvalue %dx.types.ResRet.i32 %49, 0
  %51 = bitcast i32 %50 to float
  %52 = call %dx.types.ResRet.i32 @dx.op.bufferLoad.i32(i32 68, %dx.types.Handle %1, i32 324, i32 undef)
  %53 = extractvalue %dx.types.ResRet.i32 %52, 0
  %54 = bitcast i32 %53 to float
  %55 = call %dx.types.ResRet.i32 @dx.op.bufferLoad.i32(i32 68, %dx.types.Handle %1, i32 332, i32 undef)
  %56 = extractvalue %dx.types.ResRet.i32 %55, 0
  %57 = bitcast i32 %56 to float
  %58 = call %dx.types.ResRet.i32 @dx.op.bufferLoad.i32(i32 68, %dx.types.Handle %1, i32 336, i32 undef)
  %59 = extractvalue %dx.types.ResRet.i32 %58, 0
  %60 = extractvalue %dx.types.ResRet.i32 %58, 1
  %61 = bitcast i32 %59 to float
  %62 = bitcast i32 %60 to float
  %63 = call %dx.types.ResRet.i32 @dx.op.bufferLoad.i32(i32 68, %dx.types.Handle %1, i32 344, i32 undef)
  %64 = extractvalue %dx.types.ResRet.i32 %63, 0
  %65 = extractvalue %dx.types.ResRet.i32 %63, 1
  %66 = bitcast i32 %64 to float
  %67 = bitcast i32 %65 to float
  %68 = call %dx.types.ResRet.i32 @dx.op.bufferLoad.i32(i32 68, %dx.types.Handle %1, i32 352, i32 undef)
  %69 = extractvalue %dx.types.ResRet.i32 %68, 0
  %70 = extractvalue %dx.types.ResRet.i32 %68, 1
  %71 = bitcast i32 %69 to float
  %72 = bitcast i32 %70 to float
  %73 = call %dx.types.ResRet.i32 @dx.op.bufferLoad.i32(i32 68, %dx.types.Handle %1, i32 364, i32 undef)
  %74 = extractvalue %dx.types.ResRet.i32 %73, 0
  %75 = bitcast i32 %74 to float
  %76 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %2, i32 0)
  %77 = extractvalue %dx.types.CBufRet.f32 %76, 0
  %78 = call float @dx.op.unary.f32(i32 26, float %77), !dx.precise !20
  %79 = fptosi float %78 to i32
  %80 = extractvalue %dx.types.CBufRet.f32 %76, 2
  %81 = call float @dx.op.binary.f32(i32 35, float %80, float 4.000000e+01), !dx.precise !20
  %82 = call float @dx.op.binary.f32(i32 36, float %81, float 1.000000e+03), !dx.precise !20
  %83 = fadd float %82, 1.000000e+00
  %84 = extractvalue %dx.types.CBufRet.f32 %76, 1
  %85 = call float @dx.op.binary.f32(i32 35, float %84, float %83), !dx.precise !20
  %86 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %2, i32 1)
  %87 = extractvalue %dx.types.CBufRet.f32 %86, 0
  %88 = call float @dx.op.binary.f32(i32 35, float %87, float 0.000000e+00), !dx.precise !20
  %89 = icmp eq i32 %79, 2
  br i1 %89, label %90, label %1921
; <label>:90
  %91 = fmul float %39, 0xC00A9E6A00000000
  %92 = call float @dx.op.unary.f32(i32 21, float %91), !dx.precise !20
  %93 = fadd float %92, 0x3EB0C6F7A0000000
  %94 = fdiv float %85, %82
  %95 = call float @dx.op.binary.f32(i32 35, float %94, float %93), !dx.precise !20
  %96 = fmul float %39, 0x3FF8E76C80000000
  %97 = extractvalue %dx.types.CBufRet.f32 %86, 3
  %98 = call float @dx.op.binary.f32(i32 35, float %97, float 0x3F1A36E2E0000000), !dx.precise !20
  %99 = fmul float %96, %98
  %100 = extractvalue %dx.types.CBufRet.f32 %86, 1
  %101 = call float @dx.op.binary.f32(i32 35, float %100, float 0x3F1A36E2E0000000), !dx.precise !20
  %102 = extractvalue %dx.types.CBufRet.f32 %86, 2
  %103 = call float @dx.op.binary.f32(i32 35, float %102, float 0.000000e+00), !dx.precise !20
  %104 = call float @dx.op.binary.f32(i32 36, float %103, float 2.000000e+00), !dx.precise !20
  %105 = fmul float %104, 0x3FED70A3E0000000
  %106 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %2, i32 2)
  %107 = extractvalue %dx.types.CBufRet.f32 %106, 2
  %108 = call float @dx.op.binary.f32(i32 35, float %107, float 0.000000e+00), !dx.precise !20
  %109 = call float @dx.op.binary.f32(i32 36, float %108, float 1.500000e+00), !dx.precise !20
  %110 = fdiv float %42, 0x3FEDC28F60000000
  %111 = fmul float %110, 0x3FEBD70A40000000
  %112 = extractvalue %dx.types.CBufRet.f32 %106, 0
  %113 = call float @dx.op.binary.f32(i32 35, float %112, float 0.000000e+00), !dx.precise !20
  %114 = fmul float %111, %113
  %115 = extractvalue %dx.types.CBufRet.f32 %106, 1
  %116 = call float @dx.op.binary.f32(i32 35, float %115, float 0.000000e+00), !dx.precise !20
  %117 = call float @dx.op.binary.f32(i32 36, float %116, float 1.000000e+00), !dx.precise !20
  %118 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %2, i32 5)
  %119 = extractvalue %dx.types.CBufRet.f32 %118, 0
  %120 = fcmp ogt float %119, 0.000000e+00
  br i1 %120, label %121, label %132
; <label>:121
  %122 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %2, i32 4)
  %123 = extractvalue %dx.types.CBufRet.f32 %122, 0
  %124 = extractvalue %dx.types.CBufRet.f32 %122, 1
  %125 = extractvalue %dx.types.CBufRet.f32 %122, 2
  %126 = extractvalue %dx.types.CBufRet.f32 %122, 3
  %127 = extractvalue %dx.types.CBufRet.f32 %118, 1
  %128 = extractvalue %dx.types.CBufRet.f32 %118, 2
  %129 = extractvalue %dx.types.CBufRet.f32 %118, 3
  %130 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %2, i32 6)
  %131 = extractvalue %dx.types.CBufRet.f32 %130, 2
  br label %132
; <label>:132
  %133 = phi float [ %123, %121 ], [ 0x3FE461F5E0000000, %90 ]
  %134 = phi float [ %126, %121 ], [ 0x3FD0D01480000000, %90 ]
  %135 = phi float [ %128, %121 ], [ 0.000000e+00, %90 ]
  %136 = phi float [ %124, %121 ], [ 0x3FC282CE80000000, %90 ]
  %137 = phi float [ %119, %121 ], [ 0x3FE5B22900000000, %90 ]
  %138 = phi float [ %129, %121 ], [ 0x3F9CBF1680000000, %90 ]
  %139 = phi float [ %125, %121 ], [ 0x3FC59DE440000000, %90 ]
  %140 = phi float [ %127, %121 ], [ 0x3FAE5CCB60000000, %90 ]
  %141 = phi float [ %131, %121 ], [ 0x3FF0F9CB80000000, %90 ]
  %142 = fmul float %26, 0x3FF7391880000000
  %143 = call float @dx.op.tertiary.f32(i32 46, float 0xBFCE45FC00000000, float %29, float %142), !dx.precise !20
  %144 = call float @dx.op.tertiary.f32(i32 46, float 0xBFCB82C780000000, float %32, float %143), !dx.precise !20
  %145 = fmul float %26, 0xBFB3990600000000
  %146 = call float @dx.op.tertiary.f32(i32 46, float 0x3FF2D1D640000000, float %29, float %145), !dx.precise !20
  %147 = call float @dx.op.tertiary.f32(i32 46, float 0xBFB9845C60000000, float %32, float %146), !dx.precise !20
  %148 = fmul float %26, 0x3F81080E80000000
  %149 = call float @dx.op.tertiary.f32(i32 46, float 0xBF78B57B80000000, float %29, float %148), !dx.precise !20
  %150 = call float @dx.op.tertiary.f32(i32 46, float 0x3FEFED4AC0000000, float %32, float %149), !dx.precise !20
  %151 = fdiv float %88, 0x3FC70A3D80000000
  %152 = fdiv float %92, %95
  %153 = fsub float %101, %99
  %154 = fadd float %105, -1.000000e+00
  %155 = fmul float %99, %154
  %156 = fcmp ogt float %109, 0.000000e+00
  br i1 %156, label %157, label %162
; <label>:157
  %158 = call float @dx.op.unary.f32(i32 23, float %109), !dx.precise !20
  %159 = fmul float %158, 2.000000e+00
  %160 = fsub float 3.000000e+00, %159
  %161 = fmul float %160, 0x3FF3C37740000000
  br label %162
; <label>:162
  %163 = phi float [ %161, %157 ], [ 1.000000e+00, %132 ]
  %164 = fdiv float 1.000000e+00, %163
  %165 = fdiv float %95, %92
  %166 = fmul float %99, 0x40204906E0000000
  %167 = fcmp une float %153, 0.000000e+00
  %168 = fmul float %153, 0x40193271A0000000
  %169 = fadd float %166, %168
  %170 = select i1 %167, float %169, float %166
  %171 = fadd float %165, -1.000000e+00
  %172 = call float @dx.op.unary.f32(i32 21, float %170), !dx.precise !20
  %173 = fadd float %172, -1.000000e+00
  %174 = call float @dx.op.binary.f32(i32 36, float %173, float %171), !dx.precise !20
  %175 = fdiv float 1.000000e+00, %174
  %176 = fmul float %173, %175
  %177 = call float @dx.op.unary.f32(i32 23, float %176), !dx.precise !20
  %178 = fmul float %177, 0x3FD73C5A00000000
  %179 = fadd float %178, 0x3FDE8C0900000000
  %180 = call float @dx.op.binary.f32(i32 35, float %179, float -8.500000e+00), !dx.precise !20
  %181 = call float @dx.op.binary.f32(i32 36, float %180, float 8.500000e+00), !dx.precise !20
  %182 = fmul float %181, %181
  %183 = fmul float %182, 0x3FA2B0B100000000
  %184 = fadd float %183, 0x3FD97C9BC0000000
  %185 = fmul float %182, %184
  %186 = fadd float %185, 0x3FF20DE0A0000000
  %187 = fmul float %181, %186
  %188 = fmul float %182, 0x3F8158C5A0000000
  %189 = fadd float %188, 0x3FD0C36120000000
  %190 = fmul float %182, %189
  %191 = fadd float %190, 1.000000e+00
  %192 = fdiv float %187, %191
  %193 = fmul float %192, -2.000000e+00
  %194 = fmul float %193, 0x3FF7154760000000
  %195 = call float @dx.op.unary.f32(i32 21, float %194), !dx.precise !20
  %196 = fadd float %195, 1.000000e+00
  %197 = fdiv float 1.000000e+00, %196
  %198 = fadd float %178, 0xBFDE8C0900000000
  %199 = call float @dx.op.binary.f32(i32 35, float %198, float -8.500000e+00), !dx.precise !20
  %200 = call float @dx.op.binary.f32(i32 36, float %199, float 8.500000e+00), !dx.precise !20
  %201 = fmul float %200, %200
  %202 = fmul float %201, 0x3FA2B0B100000000
  %203 = fadd float %202, 0x3FD97C9BC0000000
  %204 = fmul float %201, %203
  %205 = fadd float %204, 0x3FF20DE0A0000000
  %206 = fmul float %200, %205
  %207 = fmul float %201, 0x3F8158C5A0000000
  %208 = fadd float %207, 0x3FD0C36120000000
  %209 = fmul float %201, %208
  %210 = fadd float %209, 1.000000e+00
  %211 = fdiv float %206, %210
  %212 = fmul float %211, -2.000000e+00
  %213 = fmul float %212, 0x3FF7154760000000
  %214 = call float @dx.op.unary.f32(i32 21, float %213), !dx.precise !20
  %215 = fadd float %214, 1.000000e+00
  %216 = fdiv float 1.000000e+00, %215
  %217 = fsub float -0.000000e+00, %179
  %218 = call float @dx.op.binary.f32(i32 35, float %217, float -8.500000e+00), !dx.precise !20
  %219 = call float @dx.op.binary.f32(i32 36, float %218, float 8.500000e+00), !dx.precise !20
  %220 = fmul float %219, %219
  %221 = fmul float %220, 0x3FA2B0B100000000
  %222 = fadd float %221, 0x3FD97C9BC0000000
  %223 = fmul float %220, %222
  %224 = fadd float %223, 0x3FF20DE0A0000000
  %225 = fmul float %219, %224
  %226 = fmul float %220, 0x3F8158C5A0000000
  %227 = fadd float %226, 0x3FD0C36120000000
  %228 = fmul float %220, %227
  %229 = fadd float %228, 1.000000e+00
  %230 = fdiv float %225, %229
  %231 = fmul float %230, -2.000000e+00
  %232 = fmul float %231, 0x3FF7154760000000
  %233 = call float @dx.op.unary.f32(i32 21, float %232), !dx.precise !20
  %234 = fadd float %233, 1.000000e+00
  %235 = fdiv float 1.000000e+00, %234
  %236 = fsub float -0.000000e+00, %198
  %237 = call float @dx.op.binary.f32(i32 35, float %236, float -8.500000e+00), !dx.precise !20
  %238 = call float @dx.op.binary.f32(i32 36, float %237, float 8.500000e+00), !dx.precise !20
  %239 = fmul float %238, %238
  %240 = fmul float %239, 0x3FA2B0B100000000
  %241 = fadd float %240, 0x3FD97C9BC0000000
  %242 = fmul float %239, %241
  %243 = fadd float %242, 0x3FF20DE0A0000000
  %244 = fmul float %238, %243
  %245 = fmul float %239, 0x3F8158C5A0000000
  %246 = fadd float %245, 0x3FD0C36120000000
  %247 = fmul float %239, %246
  %248 = fadd float %247, 1.000000e+00
  %249 = fdiv float %244, %248
  %250 = fmul float %249, -2.000000e+00
  %251 = fmul float %250, 0x3FF7154760000000
  %252 = call float @dx.op.unary.f32(i32 21, float %251), !dx.precise !20
  %253 = fadd float %252, 1.000000e+00
  %254 = fdiv float 1.000000e+00, %253
  %255 = fmul float %173, %197
  %256 = fmul float %174, %216
  %257 = fsub float %255, %256
  %258 = fdiv float 1.000000e+00, %257
  %259 = fsub float %173, %171
  %260 = fmul float %259, %258
  %261 = fcmp oge float %173, %171
  %262 = fmul float %171, %254
  %263 = fsub float %171, %256
  %264 = select i1 %261, float %262, float %263
  %265 = fmul float %173, %235
  %266 = fsub float %264, %265
  %267 = fmul float %258, %266
  %268 = fmul float %137, %141
  %269 = fmul float %138, %140
  %270 = fsub float %268, %269
  %271 = fmul float %134, %141
  %272 = fmul float %135, %140
  %273 = fsub float %271, %272
  %274 = fsub float -0.000000e+00, %273
  %275 = fmul float %134, %138
  %276 = fmul float %135, %137
  %277 = fsub float %275, %276
  %278 = fmul float %136, %141
  %279 = fmul float %138, %139
  %280 = fsub float %278, %279
  %281 = fmul float %133, %141
  %282 = fmul float %135, %139
  %283 = fsub float %281, %282
  %284 = fmul float %133, %138
  %285 = fmul float %135, %136
  %286 = fsub float %284, %285
  %287 = fmul float %136, %140
  %288 = fmul float %137, %139
  %289 = fsub float %287, %288
  %290 = fmul float %133, %140
  %291 = fmul float %134, %139
  %292 = fsub float %290, %291
  %293 = fmul float %133, %137
  %294 = fmul float %134, %136
  %295 = fsub float %293, %294
  %296 = fmul float %133, %270
  %297 = fmul float %136, %274
  %298 = fadd float %296, %297
  %299 = fmul float %139, %277
  %300 = fadd float %299, %298
  %301 = fcmp une float %300, 0.000000e+00
  %302 = fdiv float 1.000000e+00, %300
  %303 = select i1 %301, float %302, float 0.000000e+00
  %304 = fmul float %270, %303
  %305 = fmul float %280, %303
  %306 = fsub float -0.000000e+00, %305
  %307 = fmul float %289, %303
  %308 = fmul float %303, %274
  %309 = fmul float %283, %303
  %310 = fmul float %292, %303
  %311 = fsub float -0.000000e+00, %310
  %312 = fmul float %277, %303
  %313 = fmul float %286, %303
  %314 = fsub float -0.000000e+00, %313
  %315 = fmul float %295, %303
  %316 = fmul float %304, 0x3FFD107080000000
  %317 = call float @dx.op.tertiary.f32(i32 46, float %306, float 0x3FD831E7A0000000, float %316), !dx.precise !20
  %318 = call float @dx.op.tertiary.f32(i32 46, float %307, float 0xBF8FA651A0000000, float %317), !dx.precise !20
  %319 = fmul float %304, 0xBFF0725F80000000
  %320 = call float @dx.op.tertiary.f32(i32 46, float %306, float 0x3FE436CF80000000, float %319), !dx.precise !20
  %321 = call float @dx.op.tertiary.f32(i32 46, float %307, float 0xBFA1C24860000000, float %320), !dx.precise !20
  %322 = fmul float %304, 0x3FC4B80320000000
  %323 = call float @dx.op.tertiary.f32(i32 46, float %306, float 0xBF83F0CF20000000, float %322), !dx.precise !20
  %324 = call float @dx.op.tertiary.f32(i32 46, float %307, float 0x3FF23A26A0000000, float %323), !dx.precise !20
  %325 = fmul float %308, 0x3FFD107080000000
  %326 = call float @dx.op.tertiary.f32(i32 46, float %309, float 0x3FD831E7A0000000, float %325), !dx.precise !20
  %327 = call float @dx.op.tertiary.f32(i32 46, float %311, float 0xBF8FA651A0000000, float %326), !dx.precise !20
  %328 = fmul float %308, 0xBFF0725F80000000
  %329 = call float @dx.op.tertiary.f32(i32 46, float %309, float 0x3FE436CF80000000, float %328), !dx.precise !20
  %330 = call float @dx.op.tertiary.f32(i32 46, float %311, float 0xBFA1C24860000000, float %329), !dx.precise !20
  %331 = fmul float %308, 0x3FC4B80320000000
  %332 = call float @dx.op.tertiary.f32(i32 46, float %309, float 0xBF83F0CF20000000, float %331), !dx.precise !20
  %333 = call float @dx.op.tertiary.f32(i32 46, float %311, float 0x3FF23A26A0000000, float %332), !dx.precise !20
  %334 = fmul float %312, 0x3FFD107080000000
  %335 = call float @dx.op.tertiary.f32(i32 46, float %314, float 0x3FD831E7A0000000, float %334), !dx.precise !20
  %336 = call float @dx.op.tertiary.f32(i32 46, float %315, float 0xBF8FA651A0000000, float %335), !dx.precise !20
  %337 = fmul float %312, 0xBFF0725F80000000
  %338 = call float @dx.op.tertiary.f32(i32 46, float %314, float 0x3FE436CF80000000, float %337), !dx.precise !20
  %339 = call float @dx.op.tertiary.f32(i32 46, float %315, float 0xBFA1C24860000000, float %338), !dx.precise !20
  %340 = fmul float %312, 0x3FC4B80320000000
  %341 = call float @dx.op.tertiary.f32(i32 46, float %314, float 0xBF83F0CF20000000, float %340), !dx.precise !20
  %342 = call float @dx.op.tertiary.f32(i32 46, float %315, float 0x3FF23A26A0000000, float %341), !dx.precise !20
  %343 = fmul float %144, %151
  %344 = fmul float %147, %151
  %345 = fmul float %150, %151
  %346 = fmul float %343, 0x3FDC9B5380000000
  %347 = call float @dx.op.tertiary.f32(i32 46, float 0x3FE0114A40000000, float %344, float %346), !dx.precise !20
  %348 = call float @dx.op.tertiary.f32(i32 46, float 0x3FAA10BB40000000, float %345, float %347), !dx.precise !20
  %349 = fmul float %343, 0x3FC402A1C0000000
  %350 = call float @dx.op.tertiary.f32(i32 46, float 0x3FE88F62A0000000, float %344, float %349), !dx.precise !20
  %351 = call float @dx.op.tertiary.f32(i32 46, float 0x3FB37FA500000000, float %345, float %350), !dx.precise !20
  %352 = fmul float %343, 0x3F78FB7540000000
  %353 = call float @dx.op.tertiary.f32(i32 46, float 0x3FA0113EC0000000, float %344, float %352), !dx.precise !20
  %354 = call float @dx.op.tertiary.f32(i32 46, float 0x3FEECCF580000000, float %345, float %353), !dx.precise !20
  %355 = call float @dx.op.binary.f32(i32 36, float %351, float %354), !dx.precise !20
  %356 = call float @dx.op.binary.f32(i32 36, float %348, float %355), !dx.precise !20
  %357 = fcmp olt float %356, 0.000000e+00
  br i1 %357, label %358, label %371, !dx.controlflow.hints !21
; <label>:358
  %359 = call float @dx.op.dot3.f32(i32 55, float 0x3FDC457920000000, float 0x3FE17FFCE0000000, float 0x3F875198A0000000, float %348, float %351, float %354), !dx.precise !20
  %360 = fcmp ogt float %359, 0.000000e+00
  br i1 %360, label %361, label %371
; <label>:361
  %362 = fsub float %348, %356
  %363 = fsub float %351, %356
  %364 = fsub float %354, %356
  %365 = fsub float %359, %356
  %366 = call float @dx.op.binary.f32(i32 35, float %365, float 0x3810000000000000), !dx.precise !20
  %367 = fdiv float %359, %366
  %368 = fmul float %362, %367
  %369 = fmul float %363, %367
  %370 = fmul float %364, %367
  br label %371
; <label>:371
  %372 = phi float [ %348, %162 ], [ %368, %361 ], [ 0.000000e+00, %358 ]
  %373 = phi float [ %351, %162 ], [ %369, %361 ], [ 0.000000e+00, %358 ]
  %374 = phi float [ %354, %162 ], [ %370, %361 ], [ 0.000000e+00, %358 ]
  %375 = fcmp oeq float %372, 0.000000e+00
  %376 = fcmp oeq float %373, 0.000000e+00
  %377 = fcmp oeq float %374, 0.000000e+00
  %378 = and i1 %375, %376
  %379 = and i1 %378, %377
  br i1 %379, label %1696, label %380
; <label>:380
  %381 = fcmp ogt float %372, 0.000000e+00
  %382 = fcmp ogt float %373, 0.000000e+00
  %383 = fcmp ogt float %374, 0.000000e+00
  %384 = select i1 %381, float %372, float 1.000000e+00
  %385 = select i1 %382, float %373, float 1.000000e+00
  %386 = select i1 %383, float %374, float 1.000000e+00
  %387 = call float @dx.op.unary.f32(i32 23, float %384), !dx.precise !20
  %388 = call float @dx.op.unary.f32(i32 23, float %385), !dx.precise !20
  %389 = call float @dx.op.unary.f32(i32 23, float %386), !dx.precise !20
  %390 = fmul float %99, %387
  %391 = fmul float %99, %388
  %392 = fmul float %99, %389
  br i1 %167, label %393, label %399
; <label>:393
  %394 = fcmp ogt float %387, 0.000000e+00
  %395 = fcmp ogt float %388, 0.000000e+00
  %396 = fcmp ogt float %389, 0.000000e+00
  %397 = or i1 %394, %395
  %398 = or i1 %397, %396
  br i1 %398, label %407, label %399
; <label>:399
  %400 = fcmp une float %155, 0.000000e+00
  br i1 %400, label %401, label %564
; <label>:401
  %402 = fcmp olt float %387, 0.000000e+00
  %403 = fcmp olt float %388, 0.000000e+00
  %404 = fcmp olt float %389, 0.000000e+00
  %405 = or i1 %402, %403
  %406 = or i1 %405, %404
  br i1 %406, label %407, label %564, !dx.controlflow.hints !22
; <label>:407
  %408 = call float @dx.op.unary.f32(i32 6, float %387), !dx.precise !20
  %409 = call float @dx.op.unary.f32(i32 6, float %388), !dx.precise !20
  %410 = call float @dx.op.unary.f32(i32 6, float %389), !dx.precise !20
  %411 = fcmp ogt float %408, 0.000000e+00
  %412 = fcmp ogt float %409, 0.000000e+00
  %413 = fcmp ogt float %410, 0.000000e+00
  %414 = select i1 %411, float %408, float 1.000000e+00
  %415 = select i1 %412, float %409, float 1.000000e+00
  %416 = select i1 %413, float %410, float 1.000000e+00
  %417 = fmul float %414, 0x3FE1455720000000
  %418 = fmul float %415, 0x3FE1455720000000
  %419 = fmul float %416, 0x3FE1455720000000
  %420 = call float @dx.op.unary.f32(i32 23, float %417), !dx.precise !20
  %421 = call float @dx.op.unary.f32(i32 23, float %418), !dx.precise !20
  %422 = call float @dx.op.unary.f32(i32 23, float %419), !dx.precise !20
  %423 = fmul float %420, 0x3FE8212280000000
  %424 = fmul float %421, 0x3FE8212280000000
  %425 = fmul float %422, 0x3FE8212280000000
  %426 = fadd float %423, 0x3FCD6A6760000000
  %427 = fadd float %424, 0x3FCD6A6760000000
  %428 = fadd float %425, 0x3FCD6A6760000000
  %429 = call float @dx.op.binary.f32(i32 35, float %426, float -8.500000e+00), !dx.precise !20
  %430 = call float @dx.op.binary.f32(i32 35, float %427, float -8.500000e+00), !dx.precise !20
  %431 = call float @dx.op.binary.f32(i32 35, float %428, float -8.500000e+00), !dx.precise !20
  %432 = call float @dx.op.binary.f32(i32 36, float %429, float 8.500000e+00), !dx.precise !20
  %433 = call float @dx.op.binary.f32(i32 36, float %430, float 8.500000e+00), !dx.precise !20
  %434 = call float @dx.op.binary.f32(i32 36, float %431, float 8.500000e+00), !dx.precise !20
  %435 = fmul float %432, %432
  %436 = fmul float %433, %433
  %437 = fmul float %434, %434
  %438 = fmul float %435, 0x3FA2B0B100000000
  %439 = fmul float %436, 0x3FA2B0B100000000
  %440 = fmul float %437, 0x3FA2B0B100000000
  %441 = fadd float %438, 0x3FD97C9BC0000000
  %442 = fadd float %439, 0x3FD97C9BC0000000
  %443 = fadd float %440, 0x3FD97C9BC0000000
  %444 = fmul float %435, %441
  %445 = fmul float %436, %442
  %446 = fmul float %437, %443
  %447 = fadd float %444, 0x3FF20DE0A0000000
  %448 = fadd float %445, 0x3FF20DE0A0000000
  %449 = fadd float %446, 0x3FF20DE0A0000000
  %450 = fmul float %432, %447
  %451 = fmul float %433, %448
  %452 = fmul float %434, %449
  %453 = fmul float %435, 0x3F8158C5A0000000
  %454 = fmul float %436, 0x3F8158C5A0000000
  %455 = fmul float %437, 0x3F8158C5A0000000
  %456 = fadd float %453, 0x3FD0C36120000000
  %457 = fadd float %454, 0x3FD0C36120000000
  %458 = fadd float %455, 0x3FD0C36120000000
  %459 = fmul float %435, %456
  %460 = fmul float %436, %457
  %461 = fmul float %437, %458
  %462 = fadd float %459, 1.000000e+00
  %463 = fadd float %460, 1.000000e+00
  %464 = fadd float %461, 1.000000e+00
  %465 = fdiv float %450, %462
  %466 = fdiv float %451, %463
  %467 = fdiv float %452, %464
  %468 = fmul float %465, -2.000000e+00
  %469 = fmul float %466, -2.000000e+00
  %470 = fmul float %467, -2.000000e+00
  %471 = fmul float %468, 0x3FF7154760000000
  %472 = fmul float %469, 0x3FF7154760000000
  %473 = fmul float %470, 0x3FF7154760000000
  %474 = call float @dx.op.unary.f32(i32 21, float %471), !dx.precise !20
  %475 = call float @dx.op.unary.f32(i32 21, float %472), !dx.precise !20
  %476 = call float @dx.op.unary.f32(i32 21, float %473), !dx.precise !20
  %477 = fadd float %474, 1.000000e+00
  %478 = fadd float %475, 1.000000e+00
  %479 = fadd float %476, 1.000000e+00
  %480 = fdiv float 1.000000e+00, %477
  %481 = fdiv float 1.000000e+00, %478
  %482 = fdiv float 1.000000e+00, %479
  %483 = fmul float %414, %480
  %484 = fmul float %415, %481
  %485 = fmul float %416, %482
  %486 = fadd float %423, 0xBFCD6A6760000000
  %487 = fadd float %424, 0xBFCD6A6760000000
  %488 = fadd float %425, 0xBFCD6A6760000000
  %489 = call float @dx.op.binary.f32(i32 35, float %486, float -8.500000e+00), !dx.precise !20
  %490 = call float @dx.op.binary.f32(i32 35, float %487, float -8.500000e+00), !dx.precise !20
  %491 = call float @dx.op.binary.f32(i32 35, float %488, float -8.500000e+00), !dx.precise !20
  %492 = call float @dx.op.binary.f32(i32 36, float %489, float 8.500000e+00), !dx.precise !20
  %493 = call float @dx.op.binary.f32(i32 36, float %490, float 8.500000e+00), !dx.precise !20
  %494 = call float @dx.op.binary.f32(i32 36, float %491, float 8.500000e+00), !dx.precise !20
  %495 = fmul float %492, %492
  %496 = fmul float %493, %493
  %497 = fmul float %494, %494
  %498 = fmul float %495, 0x3FA2B0B100000000
  %499 = fmul float %496, 0x3FA2B0B100000000
  %500 = fmul float %497, 0x3FA2B0B100000000
  %501 = fadd float %498, 0x3FD97C9BC0000000
  %502 = fadd float %499, 0x3FD97C9BC0000000
  %503 = fadd float %500, 0x3FD97C9BC0000000
  %504 = fmul float %495, %501
  %505 = fmul float %496, %502
  %506 = fmul float %497, %503
  %507 = fadd float %504, 0x3FF20DE0A0000000
  %508 = fadd float %505, 0x3FF20DE0A0000000
  %509 = fadd float %506, 0x3FF20DE0A0000000
  %510 = fmul float %492, %507
  %511 = fmul float %493, %508
  %512 = fmul float %494, %509
  %513 = fmul float %495, 0x3F8158C5A0000000
  %514 = fmul float %496, 0x3F8158C5A0000000
  %515 = fmul float %497, 0x3F8158C5A0000000
  %516 = fadd float %513, 0x3FD0C36120000000
  %517 = fadd float %514, 0x3FD0C36120000000
  %518 = fadd float %515, 0x3FD0C36120000000
  %519 = fmul float %495, %516
  %520 = fmul float %496, %517
  %521 = fmul float %497, %518
  %522 = fadd float %519, 1.000000e+00
  %523 = fadd float %520, 1.000000e+00
  %524 = fadd float %521, 1.000000e+00
  %525 = fdiv float %510, %522
  %526 = fdiv float %511, %523
  %527 = fdiv float %512, %524
  %528 = fmul float %525, -2.000000e+00
  %529 = fmul float %526, -2.000000e+00
  %530 = fmul float %527, -2.000000e+00
  %531 = fmul float %528, 0x3FF7154760000000
  %532 = fmul float %529, 0x3FF7154760000000
  %533 = fmul float %530, 0x3FF7154760000000
  %534 = call float @dx.op.unary.f32(i32 21, float %531), !dx.precise !20
  %535 = call float @dx.op.unary.f32(i32 21, float %532), !dx.precise !20
  %536 = call float @dx.op.unary.f32(i32 21, float %533), !dx.precise !20
  %537 = fadd float %534, 1.000000e+00
  %538 = fadd float %535, 1.000000e+00
  %539 = fadd float %536, 1.000000e+00
  %540 = fdiv float 1.000000e+00, %537
  %541 = fdiv float 1.000000e+00, %538
  %542 = fdiv float 1.000000e+00, %539
  %543 = fmul float %540, 0x3FFDA532E0000000
  %544 = fmul float %541, 0x3FFDA532E0000000
  %545 = fmul float %542, 0x3FFDA532E0000000
  %546 = fsub float %483, %543
  %547 = fsub float %484, %544
  %548 = fsub float %485, %545
  %549 = select i1 %411, float %546, float 0.000000e+00
  %550 = select i1 %412, float %547, float 0.000000e+00
  %551 = select i1 %413, float %548, float 0.000000e+00
  %552 = fcmp oge float %387, 0.000000e+00
  %553 = fcmp oge float %388, 0.000000e+00
  %554 = fcmp oge float %389, 0.000000e+00
  %555 = select i1 %552, float %153, float %155
  %556 = select i1 %553, float %153, float %155
  %557 = select i1 %554, float %153, float %155
  %558 = fmul float %555, %549
  %559 = fmul float %556, %550
  %560 = fmul float %557, %551
  %561 = fadd float %390, %558
  %562 = fadd float %391, %559
  %563 = fadd float %392, %560
  br label %564
; <label>:564
  %565 = phi float [ %561, %407 ], [ %390, %401 ], [ %390, %399 ]
  %566 = phi float [ %562, %407 ], [ %391, %401 ], [ %391, %399 ]
  %567 = phi float [ %563, %407 ], [ %392, %401 ], [ %392, %399 ]
  br i1 %156, label %568, label %722
; <label>:568
  %569 = fcmp olt float %387, 0.000000e+00
  %570 = fcmp olt float %388, 0.000000e+00
  %571 = fcmp olt float %389, 0.000000e+00
  %572 = or i1 %569, %570
  %573 = or i1 %572, %571
  br i1 %573, label %574, label %722, !dx.controlflow.hints !23
; <label>:574
  %575 = fsub float -0.000000e+00, %387
  %576 = fsub float -0.000000e+00, %388
  %577 = fsub float -0.000000e+00, %389
  %578 = fcmp olt float %387, -0.000000e+00
  %579 = fcmp olt float %388, -0.000000e+00
  %580 = fcmp olt float %389, -0.000000e+00
  %581 = select i1 %578, float %575, float 1.000000e+00
  %582 = select i1 %579, float %576, float 1.000000e+00
  %583 = select i1 %580, float %577, float 1.000000e+00
  %584 = fmul float %164, %581
  %585 = fmul float %164, %582
  %586 = fmul float %164, %583
  %587 = call float @dx.op.unary.f32(i32 23, float %584), !dx.precise !20
  %588 = call float @dx.op.unary.f32(i32 23, float %585), !dx.precise !20
  %589 = call float @dx.op.unary.f32(i32 23, float %586), !dx.precise !20
  %590 = fmul float %587, 0x3FE8212280000000
  %591 = fmul float %588, 0x3FE8212280000000
  %592 = fmul float %589, 0x3FE8212280000000
  %593 = fadd float %590, 0x3FCD6A6760000000
  %594 = fadd float %591, 0x3FCD6A6760000000
  %595 = fadd float %592, 0x3FCD6A6760000000
  %596 = call float @dx.op.binary.f32(i32 35, float %593, float -8.500000e+00), !dx.precise !20
  %597 = call float @dx.op.binary.f32(i32 35, float %594, float -8.500000e+00), !dx.precise !20
  %598 = call float @dx.op.binary.f32(i32 35, float %595, float -8.500000e+00), !dx.precise !20
  %599 = call float @dx.op.binary.f32(i32 36, float %596, float 8.500000e+00), !dx.precise !20
  %600 = call float @dx.op.binary.f32(i32 36, float %597, float 8.500000e+00), !dx.precise !20
  %601 = call float @dx.op.binary.f32(i32 36, float %598, float 8.500000e+00), !dx.precise !20
  %602 = fmul float %599, %599
  %603 = fmul float %600, %600
  %604 = fmul float %601, %601
  %605 = fmul float %602, 0x3FA2B0B100000000
  %606 = fmul float %603, 0x3FA2B0B100000000
  %607 = fmul float %604, 0x3FA2B0B100000000
  %608 = fadd float %605, 0x3FD97C9BC0000000
  %609 = fadd float %606, 0x3FD97C9BC0000000
  %610 = fadd float %607, 0x3FD97C9BC0000000
  %611 = fmul float %602, %608
  %612 = fmul float %603, %609
  %613 = fmul float %604, %610
  %614 = fadd float %611, 0x3FF20DE0A0000000
  %615 = fadd float %612, 0x3FF20DE0A0000000
  %616 = fadd float %613, 0x3FF20DE0A0000000
  %617 = fmul float %599, %614
  %618 = fmul float %600, %615
  %619 = fmul float %601, %616
  %620 = fmul float %602, 0x3F8158C5A0000000
  %621 = fmul float %603, 0x3F8158C5A0000000
  %622 = fmul float %604, 0x3F8158C5A0000000
  %623 = fadd float %620, 0x3FD0C36120000000
  %624 = fadd float %621, 0x3FD0C36120000000
  %625 = fadd float %622, 0x3FD0C36120000000
  %626 = fmul float %602, %623
  %627 = fmul float %603, %624
  %628 = fmul float %604, %625
  %629 = fadd float %626, 1.000000e+00
  %630 = fadd float %627, 1.000000e+00
  %631 = fadd float %628, 1.000000e+00
  %632 = fdiv float %617, %629
  %633 = fdiv float %618, %630
  %634 = fdiv float %619, %631
  %635 = fmul float %632, -2.000000e+00
  %636 = fmul float %633, -2.000000e+00
  %637 = fmul float %634, -2.000000e+00
  %638 = fmul float %635, 0x3FF7154760000000
  %639 = fmul float %636, 0x3FF7154760000000
  %640 = fmul float %637, 0x3FF7154760000000
  %641 = call float @dx.op.unary.f32(i32 21, float %638), !dx.precise !20
  %642 = call float @dx.op.unary.f32(i32 21, float %639), !dx.precise !20
  %643 = call float @dx.op.unary.f32(i32 21, float %640), !dx.precise !20
  %644 = fadd float %641, 1.000000e+00
  %645 = fadd float %642, 1.000000e+00
  %646 = fadd float %643, 1.000000e+00
  %647 = fdiv float 1.000000e+00, %644
  %648 = fdiv float 1.000000e+00, %645
  %649 = fdiv float 1.000000e+00, %646
  %650 = fmul float %581, %647
  %651 = fmul float %582, %648
  %652 = fmul float %583, %649
  %653 = fadd float %590, 0xBFCD6A6760000000
  %654 = fadd float %591, 0xBFCD6A6760000000
  %655 = fadd float %592, 0xBFCD6A6760000000
  %656 = call float @dx.op.binary.f32(i32 35, float %653, float -8.500000e+00), !dx.precise !20
  %657 = call float @dx.op.binary.f32(i32 35, float %654, float -8.500000e+00), !dx.precise !20
  %658 = call float @dx.op.binary.f32(i32 35, float %655, float -8.500000e+00), !dx.precise !20
  %659 = call float @dx.op.binary.f32(i32 36, float %656, float 8.500000e+00), !dx.precise !20
  %660 = call float @dx.op.binary.f32(i32 36, float %657, float 8.500000e+00), !dx.precise !20
  %661 = call float @dx.op.binary.f32(i32 36, float %658, float 8.500000e+00), !dx.precise !20
  %662 = fmul float %659, %659
  %663 = fmul float %660, %660
  %664 = fmul float %661, %661
  %665 = fmul float %662, 0x3FA2B0B100000000
  %666 = fmul float %663, 0x3FA2B0B100000000
  %667 = fmul float %664, 0x3FA2B0B100000000
  %668 = fadd float %665, 0x3FD97C9BC0000000
  %669 = fadd float %666, 0x3FD97C9BC0000000
  %670 = fadd float %667, 0x3FD97C9BC0000000
  %671 = fmul float %662, %668
  %672 = fmul float %663, %669
  %673 = fmul float %664, %670
  %674 = fadd float %671, 0x3FF20DE0A0000000
  %675 = fadd float %672, 0x3FF20DE0A0000000
  %676 = fadd float %673, 0x3FF20DE0A0000000
  %677 = fmul float %659, %674
  %678 = fmul float %660, %675
  %679 = fmul float %661, %676
  %680 = fmul float %662, 0x3F8158C5A0000000
  %681 = fmul float %663, 0x3F8158C5A0000000
  %682 = fmul float %664, 0x3F8158C5A0000000
  %683 = fadd float %680, 0x3FD0C36120000000
  %684 = fadd float %681, 0x3FD0C36120000000
  %685 = fadd float %682, 0x3FD0C36120000000
  %686 = fmul float %662, %683
  %687 = fmul float %663, %684
  %688 = fmul float %664, %685
  %689 = fadd float %686, 1.000000e+00
  %690 = fadd float %687, 1.000000e+00
  %691 = fadd float %688, 1.000000e+00
  %692 = fdiv float %677, %689
  %693 = fdiv float %678, %690
  %694 = fdiv float %679, %691
  %695 = fmul float %692, -2.000000e+00
  %696 = fmul float %693, -2.000000e+00
  %697 = fmul float %694, -2.000000e+00
  %698 = fmul float %695, 0x3FF7154760000000
  %699 = fmul float %696, 0x3FF7154760000000
  %700 = fmul float %697, 0x3FF7154760000000
  %701 = call float @dx.op.unary.f32(i32 21, float %698), !dx.precise !20
  %702 = call float @dx.op.unary.f32(i32 21, float %699), !dx.precise !20
  %703 = call float @dx.op.unary.f32(i32 21, float %700), !dx.precise !20
  %704 = fadd float %701, 1.000000e+00
  %705 = fadd float %702, 1.000000e+00
  %706 = fadd float %703, 1.000000e+00
  %707 = fdiv float 1.000000e+00, %704
  %708 = fdiv float 1.000000e+00, %705
  %709 = fdiv float 1.000000e+00, %706
  %710 = fmul float %163, %707
  %711 = fmul float %163, %708
  %712 = fmul float %163, %709
  %713 = fsub float %650, %710
  %714 = fsub float %651, %711
  %715 = fsub float %652, %712
  %716 = select i1 %578, float %713, float 0.000000e+00
  %717 = select i1 %579, float %714, float 0.000000e+00
  %718 = select i1 %580, float %715, float 0.000000e+00
  %719 = fsub float %565, %716
  %720 = fsub float %566, %717
  %721 = fsub float %567, %718
  br label %722
; <label>:722
  %723 = phi float [ %719, %574 ], [ %565, %568 ], [ %565, %564 ]
  %724 = phi float [ %720, %574 ], [ %566, %568 ], [ %566, %564 ]
  %725 = phi float [ %721, %574 ], [ %567, %568 ], [ %567, %564 ]
  %726 = and i1 %381, %382
  %727 = and i1 %726, %383
  br i1 %727, label %728, label %737
; <label>:728
  %729 = fcmp oge float %723, %170
  %730 = fcmp oge float %724, %170
  %731 = fcmp oge float %725, %170
  %732 = and i1 %729, %730
  %733 = and i1 %732, %731
  br i1 %733, label %734, label %737
; <label>:734
  %735 = fmul float %95, 0x3FEE6A22A0000000
  %736 = fmul float %95, 0x3FF16CC7C0000000
  br label %1696
; <label>:737
  %738 = call float @dx.op.binary.f32(i32 36, float %723, float %170), !dx.precise !20
  %739 = call float @dx.op.binary.f32(i32 36, float %724, float %170), !dx.precise !20
  %740 = call float @dx.op.binary.f32(i32 36, float %725, float %170), !dx.precise !20
  %741 = call float @dx.op.unary.f32(i32 21, float %738), !dx.precise !20
  %742 = call float @dx.op.unary.f32(i32 21, float %739), !dx.precise !20
  %743 = call float @dx.op.unary.f32(i32 21, float %740), !dx.precise !20
  %744 = fcmp ogt float %723, 0.000000e+00
  %745 = fcmp ogt float %724, 0.000000e+00
  %746 = fcmp ogt float %725, 0.000000e+00
  %747 = or i1 %744, %745
  %748 = or i1 %747, %746
  br i1 %748, label %749, label %936, !dx.controlflow.hints !24
; <label>:749
  %750 = fadd float %741, -1.000000e+00
  %751 = fadd float %742, -1.000000e+00
  %752 = fadd float %743, -1.000000e+00
  %753 = call float @dx.op.binary.f32(i32 35, float %750, float 0.000000e+00), !dx.precise !20
  %754 = call float @dx.op.binary.f32(i32 35, float %751, float 0.000000e+00), !dx.precise !20
  %755 = call float @dx.op.binary.f32(i32 35, float %752, float 0.000000e+00), !dx.precise !20
  %756 = fcmp ogt float %753, 0.000000e+00
  %757 = fcmp ogt float %754, 0.000000e+00
  %758 = fcmp ogt float %755, 0.000000e+00
  %759 = select i1 %756, float %753, float 1.000000e+00
  %760 = select i1 %757, float %754, float 1.000000e+00
  %761 = select i1 %758, float %755, float 1.000000e+00
  %762 = fmul float %175, %759
  %763 = fmul float %175, %760
  %764 = fmul float %175, %761
  %765 = call float @dx.op.unary.f32(i32 23, float %762), !dx.precise !20
  %766 = call float @dx.op.unary.f32(i32 23, float %763), !dx.precise !20
  %767 = call float @dx.op.unary.f32(i32 23, float %764), !dx.precise !20
  %768 = fmul float %765, 0x3FD73C5A00000000
  %769 = fmul float %766, 0x3FD73C5A00000000
  %770 = fmul float %767, 0x3FD73C5A00000000
  %771 = fadd float %768, 0x3FDE8C0900000000
  %772 = fadd float %769, 0x3FDE8C0900000000
  %773 = fadd float %770, 0x3FDE8C0900000000
  %774 = fsub float -0.000000e+00, %771
  %775 = fsub float -0.000000e+00, %772
  %776 = fsub float -0.000000e+00, %773
  %777 = call float @dx.op.binary.f32(i32 35, float %774, float -8.500000e+00), !dx.precise !20
  %778 = call float @dx.op.binary.f32(i32 35, float %775, float -8.500000e+00), !dx.precise !20
  %779 = call float @dx.op.binary.f32(i32 35, float %776, float -8.500000e+00), !dx.precise !20
  %780 = call float @dx.op.binary.f32(i32 36, float %777, float 8.500000e+00), !dx.precise !20
  %781 = call float @dx.op.binary.f32(i32 36, float %778, float 8.500000e+00), !dx.precise !20
  %782 = call float @dx.op.binary.f32(i32 36, float %779, float 8.500000e+00), !dx.precise !20
  %783 = fmul float %780, %780
  %784 = fmul float %781, %781
  %785 = fmul float %782, %782
  %786 = fmul float %783, 0x3FA2B0B100000000
  %787 = fmul float %784, 0x3FA2B0B100000000
  %788 = fmul float %785, 0x3FA2B0B100000000
  %789 = fadd float %786, 0x3FD97C9BC0000000
  %790 = fadd float %787, 0x3FD97C9BC0000000
  %791 = fadd float %788, 0x3FD97C9BC0000000
  %792 = fmul float %783, %789
  %793 = fmul float %784, %790
  %794 = fmul float %785, %791
  %795 = fadd float %792, 0x3FF20DE0A0000000
  %796 = fadd float %793, 0x3FF20DE0A0000000
  %797 = fadd float %794, 0x3FF20DE0A0000000
  %798 = fmul float %780, %795
  %799 = fmul float %781, %796
  %800 = fmul float %782, %797
  %801 = fmul float %783, 0x3F8158C5A0000000
  %802 = fmul float %784, 0x3F8158C5A0000000
  %803 = fmul float %785, 0x3F8158C5A0000000
  %804 = fadd float %801, 0x3FD0C36120000000
  %805 = fadd float %802, 0x3FD0C36120000000
  %806 = fadd float %803, 0x3FD0C36120000000
  %807 = fmul float %783, %804
  %808 = fmul float %784, %805
  %809 = fmul float %785, %806
  %810 = fadd float %807, 1.000000e+00
  %811 = fadd float %808, 1.000000e+00
  %812 = fadd float %809, 1.000000e+00
  %813 = fdiv float %798, %810
  %814 = fdiv float %799, %811
  %815 = fdiv float %800, %812
  %816 = fmul float %813, -2.000000e+00
  %817 = fmul float %814, -2.000000e+00
  %818 = fmul float %815, -2.000000e+00
  %819 = fmul float %816, 0x3FF7154760000000
  %820 = fmul float %817, 0x3FF7154760000000
  %821 = fmul float %818, 0x3FF7154760000000
  %822 = call float @dx.op.unary.f32(i32 21, float %819), !dx.precise !20
  %823 = call float @dx.op.unary.f32(i32 21, float %820), !dx.precise !20
  %824 = call float @dx.op.unary.f32(i32 21, float %821), !dx.precise !20
  %825 = fadd float %822, 1.000000e+00
  %826 = fadd float %823, 1.000000e+00
  %827 = fadd float %824, 1.000000e+00
  %828 = fdiv float 1.000000e+00, %825
  %829 = fdiv float 1.000000e+00, %826
  %830 = fdiv float 1.000000e+00, %827
  %831 = select i1 %756, float %828, float 1.000000e+00
  %832 = select i1 %757, float %829, float 1.000000e+00
  %833 = select i1 %758, float %830, float 1.000000e+00
  %834 = fadd float %768, 0xBFDE8C0900000000
  %835 = fadd float %769, 0xBFDE8C0900000000
  %836 = fadd float %770, 0xBFDE8C0900000000
  %837 = call float @dx.op.binary.f32(i32 35, float %834, float -8.500000e+00), !dx.precise !20
  %838 = call float @dx.op.binary.f32(i32 35, float %835, float -8.500000e+00), !dx.precise !20
  %839 = call float @dx.op.binary.f32(i32 35, float %836, float -8.500000e+00), !dx.precise !20
  %840 = call float @dx.op.binary.f32(i32 36, float %837, float 8.500000e+00), !dx.precise !20
  %841 = call float @dx.op.binary.f32(i32 36, float %838, float 8.500000e+00), !dx.precise !20
  %842 = call float @dx.op.binary.f32(i32 36, float %839, float 8.500000e+00), !dx.precise !20
  %843 = fmul float %840, %840
  %844 = fmul float %841, %841
  %845 = fmul float %842, %842
  %846 = fmul float %843, 0x3FA2B0B100000000
  %847 = fmul float %844, 0x3FA2B0B100000000
  %848 = fmul float %845, 0x3FA2B0B100000000
  %849 = fadd float %846, 0x3FD97C9BC0000000
  %850 = fadd float %847, 0x3FD97C9BC0000000
  %851 = fadd float %848, 0x3FD97C9BC0000000
  %852 = fmul float %843, %849
  %853 = fmul float %844, %850
  %854 = fmul float %845, %851
  %855 = fadd float %852, 0x3FF20DE0A0000000
  %856 = fadd float %853, 0x3FF20DE0A0000000
  %857 = fadd float %854, 0x3FF20DE0A0000000
  %858 = fmul float %840, %855
  %859 = fmul float %841, %856
  %860 = fmul float %842, %857
  %861 = fmul float %843, 0x3F8158C5A0000000
  %862 = fmul float %844, 0x3F8158C5A0000000
  %863 = fmul float %845, 0x3F8158C5A0000000
  %864 = fadd float %861, 0x3FD0C36120000000
  %865 = fadd float %862, 0x3FD0C36120000000
  %866 = fadd float %863, 0x3FD0C36120000000
  %867 = fmul float %843, %864
  %868 = fmul float %844, %865
  %869 = fmul float %845, %866
  %870 = fadd float %867, 1.000000e+00
  %871 = fadd float %868, 1.000000e+00
  %872 = fadd float %869, 1.000000e+00
  %873 = fdiv float %858, %870
  %874 = fdiv float %859, %871
  %875 = fdiv float %860, %872
  %876 = fmul float %873, -2.000000e+00
  %877 = fmul float %874, -2.000000e+00
  %878 = fmul float %875, -2.000000e+00
  %879 = fmul float %876, 0x3FF7154760000000
  %880 = fmul float %877, 0x3FF7154760000000
  %881 = fmul float %878, 0x3FF7154760000000
  %882 = call float @dx.op.unary.f32(i32 21, float %879), !dx.precise !20
  %883 = call float @dx.op.unary.f32(i32 21, float %880), !dx.precise !20
  %884 = call float @dx.op.unary.f32(i32 21, float %881), !dx.precise !20
  %885 = fadd float %882, 1.000000e+00
  %886 = fadd float %883, 1.000000e+00
  %887 = fadd float %884, 1.000000e+00
  %888 = fdiv float 1.000000e+00, %885
  %889 = fdiv float 1.000000e+00, %886
  %890 = fdiv float 1.000000e+00, %887
  %891 = select i1 %756, float %888, float 0.000000e+00
  %892 = select i1 %757, float %889, float 0.000000e+00
  %893 = select i1 %758, float %890, float 0.000000e+00
  %894 = fmul float %267, %753
  %895 = fmul float %267, %754
  %896 = fmul float %267, %755
  %897 = fadd float %894, 1.000000e+00
  %898 = fadd float %895, 1.000000e+00
  %899 = fadd float %896, 1.000000e+00
  %900 = fmul float %753, %831
  %901 = fmul float %754, %832
  %902 = fmul float %755, %833
  %903 = fmul float %174, %891
  %904 = fmul float %174, %892
  %905 = fmul float %174, %893
  %906 = fadd float %900, %903
  %907 = fadd float %901, %904
  %908 = fadd float %902, %905
  %909 = fmul float %260, %906
  %910 = fmul float %260, %907
  %911 = fmul float %260, %908
  %912 = fadd float %897, %909
  %913 = fadd float %898, %910
  %914 = fadd float %899, %911
  %915 = fcmp oge float %723, %170
  %916 = fcmp oge float %724, %170
  %917 = fcmp oge float %725, %170
  %918 = select i1 %915, float %165, float %912
  %919 = select i1 %916, float %165, float %913
  %920 = select i1 %917, float %165, float %914
  %921 = select i1 %744, float %918, float %741
  %922 = select i1 %745, float %919, float %742
  %923 = select i1 %746, float %920, float %743
  %924 = fsub float 1.000000e+00, %831
  %925 = fsub float 1.000000e+00, %832
  %926 = fsub float 1.000000e+00, %833
  %927 = fmul float %260, %924
  %928 = fmul float %260, %925
  %929 = fmul float %260, %926
  %930 = call float @dx.op.unary.f32(i32 7, float %927), !dx.precise !20
  %931 = call float @dx.op.unary.f32(i32 7, float %928), !dx.precise !20
  %932 = call float @dx.op.unary.f32(i32 7, float %929), !dx.precise !20
  %933 = select i1 %744, float %930, float 0.000000e+00
  %934 = select i1 %745, float %931, float 0.000000e+00
  %935 = select i1 %746, float %932, float 0.000000e+00
  br label %936
; <label>:936
  %937 = phi float [ %921, %749 ], [ %741, %737 ]
  %938 = phi float [ %922, %749 ], [ %742, %737 ]
  %939 = phi float [ %923, %749 ], [ %743, %737 ]
  %940 = phi float [ %933, %749 ], [ 0.000000e+00, %737 ]
  %941 = phi float [ %934, %749 ], [ 0.000000e+00, %737 ]
  %942 = phi float [ %935, %749 ], [ 0.000000e+00, %737 ]
  %943 = select i1 %381, float %937, float 0.000000e+00
  %944 = select i1 %382, float %938, float 0.000000e+00
  %945 = select i1 %383, float %939, float 0.000000e+00
  %946 = call float @dx.op.dot3.f32(i32 55, float 0x3FDC457920000000, float 0x3FE17FFCE0000000, float 0x3F875198A0000000, float %943, float %944, float %945), !dx.precise !20
  %947 = fcmp ugt float %946, 0.000000e+00
  br i1 %947, label %948, label %1696
; <label>:948
  %949 = fmul float %152, %946
  %950 = fcmp ult float %949, 1.000000e+00
  br i1 %950, label %954, label %951
; <label>:951
  %952 = fmul float %95, 0x3FEE6A22A0000000
  %953 = fmul float %95, 0x3FF16CC7C0000000
  br label %1696
; <label>:954
  %955 = call float @dx.op.binary.f32(i32 35, float %946, float 0x3810000000000000), !dx.precise !20
  %956 = fdiv float 1.000000e+00, %955
  %957 = fmul float %943, %956
  %958 = fmul float %944, %956
  %959 = fmul float %945, %956
  %960 = call float @dx.op.binary.f32(i32 35, float %957, float 0.000000e+00), !dx.precise !20
  %961 = call float @dx.op.binary.f32(i32 35, float %958, float 0.000000e+00), !dx.precise !20
  %962 = call float @dx.op.binary.f32(i32 35, float %959, float 0.000000e+00), !dx.precise !20
  %963 = call float @dx.op.unary.f32(i32 23, float %960), !dx.precise !20
  %964 = call float @dx.op.unary.f32(i32 23, float %961), !dx.precise !20
  %965 = call float @dx.op.unary.f32(i32 23, float %962), !dx.precise !20
  %966 = fmul float %963, 0x3FD5555560000000
  %967 = fmul float %964, 0x3FD5555560000000
  %968 = fmul float %965, 0x3FD5555560000000
  %969 = call float @dx.op.unary.f32(i32 21, float %966), !dx.precise !20
  %970 = call float @dx.op.unary.f32(i32 21, float %967), !dx.precise !20
  %971 = call float @dx.op.unary.f32(i32 21, float %968), !dx.precise !20
  %972 = fcmp ogt float %943, 0.000000e+00
  %973 = fcmp ogt float %944, 0.000000e+00
  %974 = fcmp ogt float %945, 0.000000e+00
  %975 = call float @dx.op.dot3.f32(i32 55, float 0x3FDC457920000000, float 0x3FE17FFCE0000000, float 0x3F875198A0000000, float %940, float %941, float %942), !dx.precise !20
  %976 = fmul float %117, %975
  %977 = fsub float 1.000000e+00, %976
  %978 = fmul float %114, %977
  %979 = fadd float %969, -1.000000e+00
  %980 = select i1 %972, float %979, float -1.000000e+00
  %981 = fadd float %970, -1.000000e+00
  %982 = select i1 %973, float %981, float -1.000000e+00
  %983 = fadd float %971, -1.000000e+00
  %984 = select i1 %974, float %983, float -1.000000e+00
  %985 = fmul float %980, %978
  %986 = fmul float %982, %978
  %987 = fmul float %984, %978
  %988 = call float @dx.op.unary.f32(i32 6, float %985), !dx.precise !20
  %989 = call float @dx.op.unary.f32(i32 6, float %986), !dx.precise !20
  %990 = call float @dx.op.unary.f32(i32 6, float %987), !dx.precise !20
  %991 = call float @dx.op.binary.f32(i32 35, float %989, float %990), !dx.precise !20
  %992 = call float @dx.op.binary.f32(i32 35, float %988, float %991), !dx.precise !20
  %993 = fcmp ugt float %992, 0x3E7AD7F2A0000000
  br i1 %993, label %998, label %994
; <label>:994
  %995 = fmul float %95, %949
  %996 = fmul float %995, 0x3FEE6A22A0000000
  %997 = fmul float %995, 0x3FF16CC7C0000000
  br label %1696
; <label>:998
  %999 = fsub float 1.000000e+00, %949
  %1000 = fdiv float %949, %999
  %1001 = call float @dx.op.binary.f32(i32 36, float %986, float %987), !dx.precise !20
  %1002 = call float @dx.op.binary.f32(i32 36, float %985, float %1001), !dx.precise !20
  %1003 = fcmp olt float %1002, 0xBEB0C6F7A0000000
  br i1 %1003, label %1004, label %1007
; <label>:1004
  %1005 = fdiv float -1.000000e+00, %1002
  %1006 = call float @dx.op.binary.f32(i32 36, float 1.600000e+01, float %1005), !dx.precise !20
  br label %1007
; <label>:1007
  %1008 = phi float [ %1006, %1004 ], [ 1.600000e+01, %998 ]
  %1009 = fmul float %985, %985
  %1010 = fmul float %986, %986
  %1011 = fmul float %987, %987
  %1012 = call float @dx.op.dot3.f32(i32 55, float 0x3FDC457920000000, float 0x3FE17FFCE0000000, float 0x3F875198A0000000, float %985, float %986, float %987), !dx.precise !20
  %1013 = fmul float %1012, 3.000000e+00
  %1014 = call float @dx.op.dot3.f32(i32 55, float 0x3FDC457920000000, float 0x3FE17FFCE0000000, float 0x3F875198A0000000, float %1009, float %1010, float %1011), !dx.precise !20
  %1015 = fmul float %1014, 3.000000e+00
  %1016 = fmul float %318, %985
  %1017 = call float @dx.op.tertiary.f32(i32 46, float %321, float %986, float %1016), !dx.precise !20
  %1018 = call float @dx.op.tertiary.f32(i32 46, float %324, float %987, float %1017), !dx.precise !20
  %1019 = fmul float %327, %985
  %1020 = call float @dx.op.tertiary.f32(i32 46, float %330, float %986, float %1019), !dx.precise !20
  %1021 = call float @dx.op.tertiary.f32(i32 46, float %333, float %987, float %1020), !dx.precise !20
  %1022 = fmul float %336, %985
  %1023 = call float @dx.op.tertiary.f32(i32 46, float %339, float %986, float %1022), !dx.precise !20
  %1024 = call float @dx.op.tertiary.f32(i32 46, float %342, float %987, float %1023), !dx.precise !20
  %1025 = fmul float %1018, 3.000000e+00
  %1026 = fmul float %1021, 3.000000e+00
  %1027 = fmul float %1024, 3.000000e+00
  %1028 = fsub float %1025, %1013
  %1029 = fsub float %1026, %1013
  %1030 = fsub float %1027, %1013
  %1031 = fmul float %318, %1009
  %1032 = call float @dx.op.tertiary.f32(i32 46, float %321, float %1010, float %1031), !dx.precise !20
  %1033 = call float @dx.op.tertiary.f32(i32 46, float %324, float %1011, float %1032), !dx.precise !20
  %1034 = fmul float %327, %1009
  %1035 = call float @dx.op.tertiary.f32(i32 46, float %330, float %1010, float %1034), !dx.precise !20
  %1036 = call float @dx.op.tertiary.f32(i32 46, float %333, float %1011, float %1035), !dx.precise !20
  %1037 = fmul float %336, %1009
  %1038 = call float @dx.op.tertiary.f32(i32 46, float %339, float %1010, float %1037), !dx.precise !20
  %1039 = call float @dx.op.tertiary.f32(i32 46, float %342, float %1011, float %1038), !dx.precise !20
  %1040 = fmul float %1033, 3.000000e+00
  %1041 = fmul float %1036, 3.000000e+00
  %1042 = fmul float %1039, 3.000000e+00
  %1043 = fsub float %1040, %1015
  %1044 = fsub float %1041, %1015
  %1045 = fsub float %1042, %1015
  %1046 = fcmp oge float %1028, 0.000000e+00
  %1047 = fcmp oge float %1029, 0.000000e+00
  %1048 = fcmp oge float %1030, 0.000000e+00
  %1049 = select i1 %1046, float %1000, float -1.000000e+00
  %1050 = select i1 %1047, float %1000, float -1.000000e+00
  %1051 = select i1 %1048, float %1000, float -1.000000e+00
  %1052 = fmul float %1049, %1043
  %1053 = fmul float %1050, %1044
  %1054 = fmul float %1051, %1045
  %1055 = fsub float %1052, %1015
  %1056 = fsub float %1053, %1015
  %1057 = fsub float %1054, %1015
  %1058 = fmul float %1028, %1049
  %1059 = fmul float %1029, %1050
  %1060 = fmul float %1030, %1051
  %1061 = fsub float %1058, %1013
  %1062 = fsub float %1059, %1013
  %1063 = fsub float %1060, %1013
  %1064 = fmul float %1061, %1061
  %1065 = fmul float %1062, %1062
  %1066 = fmul float %1063, %1063
  %1067 = fmul float %1055, 4.000000e+00
  %1068 = fmul float %1056, 4.000000e+00
  %1069 = fmul float %1057, 4.000000e+00
  %1070 = fadd float %1064, %1067
  %1071 = fadd float %1065, %1068
  %1072 = fadd float %1066, %1069
  %1073 = call float @dx.op.binary.f32(i32 35, float %1070, float 0.000000e+00), !dx.precise !20
  %1074 = call float @dx.op.binary.f32(i32 35, float %1071, float 0.000000e+00), !dx.precise !20
  %1075 = call float @dx.op.binary.f32(i32 35, float %1072, float 0.000000e+00), !dx.precise !20
  %1076 = call float @dx.op.unary.f32(i32 24, float %1073), !dx.precise !20
  %1077 = call float @dx.op.unary.f32(i32 24, float %1074), !dx.precise !20
  %1078 = call float @dx.op.unary.f32(i32 24, float %1075), !dx.precise !20
  %1079 = fadd float %1061, %1076
  %1080 = fadd float %1062, %1077
  %1081 = fadd float %1063, %1078
  %1082 = fdiv float 2.000000e+00, %1079
  %1083 = fdiv float 2.000000e+00, %1080
  %1084 = fdiv float 2.000000e+00, %1081
  %1085 = fcmp ogt float %1079, 0x3D71979980000000
  %1086 = fcmp ogt float %1080, 0x3D71979980000000
  %1087 = fcmp ogt float %1081, 0x3D71979980000000
  %1088 = select i1 %1085, float %1082, float %1008
  %1089 = select i1 %1086, float %1083, float %1008
  %1090 = select i1 %1087, float %1084, float %1008
  %1091 = call float @dx.op.binary.f32(i32 36, float %1089, float %1090), !dx.precise !20
  %1092 = call float @dx.op.binary.f32(i32 36, float %1088, float %1091), !dx.precise !20
  %1093 = call float @dx.op.binary.f32(i32 35, float %1092, float 0x3EB0C6F7A0000000), !dx.precise !20
  %1094 = call float @dx.op.binary.f32(i32 36, float %1093, float %1008), !dx.precise !20
  %1095 = fcmp olt float %1094, 3.000000e+00
  br i1 %1095, label %1096, label %1342, !dx.controlflow.hints !25
; <label>:1096
  %1097 = fmul float %985, %1009
  %1098 = fmul float %986, %1010
  %1099 = fmul float %987, %1011
  %1100 = call float @dx.op.dot3.f32(i32 55, float 0x3FDC457920000000, float 0x3FE17FFCE0000000, float 0x3F875198A0000000, float %1097, float %1098, float %1099), !dx.precise !20
  %1101 = fmul float %318, %1097
  %1102 = call float @dx.op.tertiary.f32(i32 46, float %321, float %1098, float %1101), !dx.precise !20
  %1103 = call float @dx.op.tertiary.f32(i32 46, float %324, float %1099, float %1102), !dx.precise !20
  %1104 = fmul float %327, %1097
  %1105 = call float @dx.op.tertiary.f32(i32 46, float %330, float %1098, float %1104), !dx.precise !20
  %1106 = call float @dx.op.tertiary.f32(i32 46, float %333, float %1099, float %1105), !dx.precise !20
  %1107 = fmul float %336, %1097
  %1108 = call float @dx.op.tertiary.f32(i32 46, float %339, float %1098, float %1107), !dx.precise !20
  %1109 = call float @dx.op.tertiary.f32(i32 46, float %342, float %1099, float %1108), !dx.precise !20
  %1110 = fsub float %1103, %1100
  %1111 = fsub float %1106, %1100
  %1112 = fsub float %1109, %1100
  br label %1113
; <label>:1113
  %1114 = phi float [ %1094, %1096 ], [ %1280, %1274 ]
  %1115 = phi float [ 0.000000e+00, %1096 ], [ %1276, %1274 ]
  %1116 = phi float [ %1008, %1096 ], [ %1277, %1274 ]
  %1117 = phi i32 [ 0, %1096 ], [ %1278, %1274 ]
  %1118 = phi i32 [ 0, %1096 ], [ %1281, %1274 ]
  %1119 = fmul float %1110, %1114
  %1120 = fmul float %1111, %1114
  %1121 = fmul float %1112, %1114
  %1122 = fadd float %1043, %1119
  %1123 = fadd float %1044, %1120
  %1124 = fadd float %1045, %1121
  %1125 = fmul float %1114, %1122
  %1126 = fmul float %1114, %1123
  %1127 = fmul float %1114, %1124
  %1128 = fadd float %1028, %1125
  %1129 = fadd float %1029, %1126
  %1130 = fadd float %1030, %1127
  %1131 = fmul float %1114, %1128
  %1132 = fmul float %1114, %1129
  %1133 = fmul float %1114, %1130
  %1134 = fmul float %1110, 3.000000e+00
  %1135 = fmul float %1111, 3.000000e+00
  %1136 = fmul float %1112, 3.000000e+00
  %1137 = fmul float %1134, %1114
  %1138 = fmul float %1135, %1114
  %1139 = fmul float %1136, %1114
  %1140 = fmul float %1043, 2.000000e+00
  %1141 = fmul float %1044, 2.000000e+00
  %1142 = fmul float %1045, 2.000000e+00
  %1143 = fadd float %1140, %1137
  %1144 = fadd float %1141, %1138
  %1145 = fadd float %1142, %1139
  %1146 = fmul float %1114, %1143
  %1147 = fmul float %1114, %1144
  %1148 = fmul float %1114, %1145
  %1149 = fadd float %1028, %1146
  %1150 = fadd float %1029, %1147
  %1151 = fadd float %1030, %1148
  %1152 = fmul float %1100, %1114
  %1153 = fadd float %1015, %1152
  %1154 = fmul float %1114, %1153
  %1155 = fadd float %1013, %1154
  %1156 = fmul float %1114, %1155
  %1157 = fadd float %1156, 1.000000e+00
  %1158 = fmul float %1100, 3.000000e+00
  %1159 = fmul float %1158, %1114
  %1160 = fmul float %1015, 2.000000e+00
  %1161 = fadd float %1160, %1159
  %1162 = fmul float %1114, %1161
  %1163 = fadd float %1013, %1162
  %1164 = fdiv float 1.000000e+00, %1157
  %1165 = fcmp oge float %1131, 0.000000e+00
  %1166 = fcmp oge float %1132, 0.000000e+00
  %1167 = fcmp oge float %1133, 0.000000e+00
  %1168 = select i1 %1165, float %1000, float -1.000000e+00
  %1169 = select i1 %1166, float %1000, float -1.000000e+00
  %1170 = select i1 %1167, float %1000, float -1.000000e+00
  %1171 = fmul float %1131, %1168
  %1172 = fmul float %1132, %1169
  %1173 = fmul float %1133, %1170
  %1174 = call float @dx.op.binary.f32(i32 35, float %1171, float 0.000000e+00), !dx.precise !20
  %1175 = call float @dx.op.binary.f32(i32 35, float %1172, float 0.000000e+00), !dx.precise !20
  %1176 = call float @dx.op.binary.f32(i32 35, float %1173, float 0.000000e+00), !dx.precise !20
  %1177 = call float @dx.op.binary.f32(i32 35, float %1175, float %1176), !dx.precise !20
  %1178 = call float @dx.op.binary.f32(i32 35, float %1174, float %1177), !dx.precise !20
  %1179 = call float @dx.op.binary.f32(i32 35, float %1178, float 0x3D71979980000000), !dx.precise !20
  %1180 = fdiv float %1174, %1179
  %1181 = fdiv float %1175, %1179
  %1182 = fdiv float %1176, %1179
  %1183 = fmul float %1180, %1180
  %1184 = fmul float %1181, %1181
  %1185 = fmul float %1182, %1182
  %1186 = fmul float %1183, %1183
  %1187 = fmul float %1184, %1184
  %1188 = fmul float %1185, %1185
  %1189 = fmul float %1186, %1186
  %1190 = fmul float %1187, %1187
  %1191 = fmul float %1188, %1188
  %1192 = fmul float %1189, %1189
  %1193 = fmul float %1190, %1190
  %1194 = fmul float %1191, %1191
  %1195 = call float @dx.op.dot3.f32(i32 55, float %1192, float %1193, float %1194, float %1192, float %1193, float %1194), !dx.precise !20
  %1196 = call float @dx.op.binary.f32(i32 35, float %1195, float 0x3810000000000000), !dx.precise !20
  %1197 = call float @dx.op.unary.f32(i32 23, float %1196), !dx.precise !20
  %1198 = fmul float %1197, 3.125000e-02
  %1199 = call float @dx.op.unary.f32(i32 21, float %1198), !dx.precise !20
  %1200 = fmul float %1164, %1179
  %1201 = fmul float %1200, %1199
  %1202 = fmul float %1163, %1164
  %1203 = fmul float %1131, %1202
  %1204 = fmul float %1132, %1202
  %1205 = fmul float %1133, %1202
  %1206 = fsub float %1149, %1203
  %1207 = fsub float %1150, %1204
  %1208 = fsub float %1151, %1205
  %1209 = fmul float %1168, %1206
  %1210 = fmul float %1169, %1207
  %1211 = fmul float %1170, %1208
  %1212 = fmul float %1189, %1192
  %1213 = fmul float %1190, %1193
  %1214 = fmul float %1191, %1194
  %1215 = fmul float %1183, %1186
  %1216 = fmul float %1184, %1187
  %1217 = fmul float %1185, %1188
  %1218 = fmul float %1180, %1215
  %1219 = fmul float %1181, %1216
  %1220 = fmul float %1182, %1217
  %1221 = fmul float %1218, %1212
  %1222 = fmul float %1219, %1213
  %1223 = fmul float %1220, %1214
  %1224 = call float @dx.op.dot3.f32(i32 55, float %1221, float %1222, float %1223, float %1209, float %1210, float %1211), !dx.precise !20
  %1225 = fmul float %1164, %1199
  %1226 = fdiv float %1225, %1196
  %1227 = fmul float %1224, %1226
  %1228 = fadd float %1201, -1.000000e+00
  %1229 = call float @dx.op.unary.f32(i32 6, float %1228), !dx.precise !20
  %1230 = fcmp ugt float %1229, 0x3EE4F8B580000000
  br i1 %1230, label %1231, label %1283
; <label>:1231
  %1232 = fcmp oge float %1114, %1008
  %1233 = fcmp olt float %1201, 1.000000e+00
  %1234 = and i1 %1232, %1233
  br i1 %1234, label %1283, label %1235
; <label>:1235
  %1236 = call float @dx.op.unary.f32(i32 24, float %1201), !dx.precise !20
  %1237 = fsub float %1201, %1236
  %1238 = fmul float %1237, 2.000000e+00
  %1239 = call float @dx.op.binary.f32(i32 35, float %1227, float 0x3D71979980000000), !dx.precise !20
  %1240 = fdiv float %1238, %1239
  %1241 = fsub float %1114, %1240
  %1242 = fcmp ogt float %1227, 0x3EB0C6F7A0000000
  br i1 %1233, label %1243, label %1265
; <label>:1243
  %1244 = call float @dx.op.binary.f32(i32 35, float %1115, float %1114), !dx.precise !20
  %1245 = icmp eq i32 %1117, 0
  br i1 %1242, label %1246, label %1258
; <label>:1246
  br i1 %1245, label %1254, label %1247
; <label>:1247
  %1248 = fcmp oge float %1241, %1244
  %1249 = fcmp ole float %1241, %1116
  %1250 = and i1 %1249, %1248
  br i1 %1250, label %1274, label %1251
; <label>:1251
  %1252 = fadd float %1116, %1244
  %1253 = fmul float %1252, 5.000000e-01
  br label %1274
; <label>:1254
  %1255 = fmul float %1114, 2.000000e+00
  %1256 = call float @dx.op.binary.f32(i32 36, float %1255, float %1008), !dx.precise !20
  %1257 = call float @dx.op.binary.f32(i32 36, float %1241, float %1256), !dx.precise !20
  br label %1274
; <label>:1258
  br i1 %1245, label %1262, label %1259
; <label>:1259
  %1260 = fadd float %1116, %1244
  %1261 = fmul float %1260, 5.000000e-01
  br label %1274
; <label>:1262
  %1263 = fmul float %1114, 1.500000e+00
  %1264 = call float @dx.op.binary.f32(i32 36, float %1263, float %1008), !dx.precise !20
  br label %1274
; <label>:1265
  %1266 = call float @dx.op.binary.f32(i32 36, float %1116, float %1114), !dx.precise !20
  %1267 = fcmp oge float %1241, %1115
  %1268 = and i1 %1242, %1267
  %1269 = fcmp ole float %1241, %1266
  %1270 = and i1 %1268, %1269
  %1271 = fadd float %1115, %1266
  %1272 = fmul float %1271, 5.000000e-01
  %1273 = select i1 %1270, float %1241, float %1272
  br label %1274
; <label>:1274
  %1275 = phi float [ %1257, %1254 ], [ %1253, %1251 ], [ %1241, %1247 ], [ %1261, %1259 ], [ %1264, %1262 ], [ %1273, %1265 ]
  %1276 = phi float [ %1244, %1254 ], [ %1244, %1251 ], [ %1244, %1247 ], [ %1244, %1259 ], [ %1244, %1262 ], [ %1115, %1265 ]
  %1277 = phi float [ %1116, %1254 ], [ %1116, %1251 ], [ %1116, %1247 ], [ %1116, %1259 ], [ %1116, %1262 ], [ %1266, %1265 ]
  %1278 = phi i32 [ 0, %1254 ], [ %1117, %1251 ], [ %1117, %1247 ], [ %1117, %1259 ], [ 0, %1262 ], [ 1, %1265 ]
  %1279 = call float @dx.op.binary.f32(i32 35, float %1275, float 0x3EB0C6F7A0000000), !dx.precise !20
  %1280 = call float @dx.op.binary.f32(i32 36, float %1279, float %1008), !dx.precise !20
  %1281 = add nuw nsw i32 %1118, 1
  %1282 = icmp slt i32 %1281, 3
  br i1 %1282, label %1113, label %1283, !llvm.loop !26
; <label>:1283
  %1284 = phi float [ %1114, %1231 ], [ %1114, %1113 ], [ %1280, %1274 ]
  %1285 = fcmp ult float %1284, 0x3F947AE140000000
  br i1 %1285, label %1306, label %1286
; <label>:1286
  %1287 = call float @dx.op.binary.f32(i32 35, float %1284, float 1.000000e+00), !dx.precise !20
  %1288 = fdiv float 1.000000e+00, %1287
  %1289 = fmul float %1284, %1288
  %1290 = fmul float %1288, %1288
  %1291 = fmul float %1289, %1289
  %1292 = fmul float %1290, %1290
  %1293 = fmul float %1291, %1291
  %1294 = fmul float %1292, %1292
  %1295 = fmul float %1293, %1293
  %1296 = fmul float %1295, 5.000000e-01
  %1297 = fmul float %1295, %1296
  %1298 = fmul float %1294, %1295
  %1299 = fadd float %1298, %1297
  %1300 = fmul float %1294, %1294
  %1301 = fadd float %1300, %1299
  %1302 = fdiv float %1299, %1301
  %1303 = call float @dx.op.unary.f32(i32 24, float %1302), !dx.precise !20
  %1304 = call float @dx.op.unary.f32(i32 24, float %1303), !dx.precise !20
  %1305 = call float @dx.op.unary.f32(i32 24, float %1304), !dx.precise !20
  br label %1306
; <label>:1306
  %1307 = phi float [ %1305, %1286 ], [ %1284, %1283 ]
  %1308 = fadd float %1307, -1.000000e+00
  %1309 = fadd float %1308, 1.000000e+00
  %1310 = fmul float %1100, %1309
  %1311 = fadd float %1015, %1310
  %1312 = fmul float %1309, %1311
  %1313 = fadd float %1013, %1312
  %1314 = fmul float %1309, %1313
  %1315 = fadd float %1314, 1.000000e+00
  %1316 = fdiv float 1.000000e+00, %1315
  %1317 = fmul float %1110, %1309
  %1318 = fmul float %1111, %1309
  %1319 = fmul float %1112, %1309
  %1320 = fadd float %1043, %1317
  %1321 = fadd float %1044, %1318
  %1322 = fadd float %1045, %1319
  %1323 = fmul float %1309, %1320
  %1324 = fmul float %1309, %1321
  %1325 = fmul float %1309, %1322
  %1326 = fadd float %1028, %1323
  %1327 = fadd float %1029, %1324
  %1328 = fadd float %1030, %1325
  %1329 = fmul float %1309, %1326
  %1330 = fmul float %1309, %1327
  %1331 = fmul float %1309, %1328
  %1332 = fmul float %95, %949
  %1333 = fmul float %1316, %1329
  %1334 = fmul float %1316, %1330
  %1335 = fmul float %1316, %1331
  %1336 = fadd float %1333, 1.000000e+00
  %1337 = fadd float %1334, 1.000000e+00
  %1338 = fadd float %1335, 1.000000e+00
  %1339 = fmul float %1332, %1336
  %1340 = fmul float %1332, %1337
  %1341 = fmul float %1332, %1338
  br label %1342
; <label>:1342
  %1343 = phi float [ %1339, %1306 ], [ 0.000000e+00, %1007 ]
  %1344 = phi float [ %1340, %1306 ], [ 0.000000e+00, %1007 ]
  %1345 = phi float [ %1341, %1306 ], [ 0.000000e+00, %1007 ]
  %1346 = phi float [ %1309, %1306 ], [ 1.000000e+00, %1007 ]
  %1347 = phi float [ %1316, %1306 ], [ 1.000000e+00, %1007 ]
  %1348 = phi i1 [ true, %1306 ], [ false, %1007 ]
  br i1 %1348, label %1381, label %1349
; <label>:1349
  %1350 = fmul float %985, %1346
  %1351 = fmul float %986, %1346
  %1352 = fmul float %987, %1346
  %1353 = fadd float %1350, 1.000000e+00
  %1354 = fadd float %1351, 1.000000e+00
  %1355 = fadd float %1352, 1.000000e+00
  %1356 = call float @dx.op.binary.f32(i32 35, float %1353, float 0.000000e+00), !dx.precise !20
  %1357 = call float @dx.op.binary.f32(i32 35, float %1354, float 0.000000e+00), !dx.precise !20
  %1358 = call float @dx.op.binary.f32(i32 35, float %1355, float 0.000000e+00), !dx.precise !20
  %1359 = fmul float %1356, %1356
  %1360 = fmul float %1357, %1357
  %1361 = fmul float %1358, %1358
  %1362 = fmul float %1356, %1359
  %1363 = fmul float %1357, %1360
  %1364 = fmul float %1358, %1361
  %1365 = call float @dx.op.dot3.f32(i32 55, float 0x3FDC457920000000, float 0x3FE17FFCE0000000, float 0x3F875198A0000000, float %1362, float %1363, float %1364), !dx.precise !20
  %1366 = fdiv float 1.000000e+00, %1365
  %1367 = fmul float %95, %949
  %1368 = fmul float %1367, %1366
  %1369 = fmul float %318, %1362
  %1370 = call float @dx.op.tertiary.f32(i32 46, float %321, float %1363, float %1369), !dx.precise !20
  %1371 = call float @dx.op.tertiary.f32(i32 46, float %324, float %1364, float %1370), !dx.precise !20
  %1372 = fmul float %327, %1362
  %1373 = call float @dx.op.tertiary.f32(i32 46, float %330, float %1363, float %1372), !dx.precise !20
  %1374 = call float @dx.op.tertiary.f32(i32 46, float %333, float %1364, float %1373), !dx.precise !20
  %1375 = fmul float %336, %1362
  %1376 = call float @dx.op.tertiary.f32(i32 46, float %339, float %1363, float %1375), !dx.precise !20
  %1377 = call float @dx.op.tertiary.f32(i32 46, float %342, float %1364, float %1376), !dx.precise !20
  %1378 = fmul float %1368, %1371
  %1379 = fmul float %1368, %1374
  %1380 = fmul float %1368, %1377
  br label %1381
; <label>:1381
  %1382 = phi float [ %1343, %1342 ], [ %1378, %1349 ]
  %1383 = phi float [ %1344, %1342 ], [ %1379, %1349 ]
  %1384 = phi float [ %1345, %1342 ], [ %1380, %1349 ]
  %1385 = phi float [ %1347, %1342 ], [ %1366, %1349 ]
  %1386 = fcmp olt float %1346, 0x3FEFFBE760000000
  br i1 %1386, label %1387, label %1677
; <label>:1387
  %1388 = call float @dx.op.binary.f32(i32 35, float %1383, float %1384), !dx.precise !20
  %1389 = call float @dx.op.binary.f32(i32 35, float %1382, float %1388), !dx.precise !20
  %1390 = fmul float %95, 0x3FEFFF2E40000000
  %1391 = fcmp olt float %1389, %1390
  br i1 %1391, label %1392, label %1677, !dx.controlflow.hints !28
; <label>:1392
  %1393 = fmul float %92, %946
  %1394 = call float @dx.op.binary.f32(i32 35, float %1393, float 0x3F1A36E2E0000000), !dx.precise !20
  %1395 = fmul float %985, %1346
  %1396 = fmul float %986, %1346
  %1397 = fmul float %987, %1346
  %1398 = fadd float %1395, 1.000000e+00
  %1399 = fadd float %1396, 1.000000e+00
  %1400 = fadd float %1397, 1.000000e+00
  %1401 = call float @dx.op.binary.f32(i32 35, float %1398, float 0.000000e+00), !dx.precise !20
  %1402 = call float @dx.op.binary.f32(i32 35, float %1399, float 0.000000e+00), !dx.precise !20
  %1403 = call float @dx.op.binary.f32(i32 35, float %1400, float 0.000000e+00), !dx.precise !20
  %1404 = fadd float %985, 1.000000e+00
  %1405 = fadd float %986, 1.000000e+00
  %1406 = fadd float %987, 1.000000e+00
  %1407 = call float @dx.op.binary.f32(i32 35, float %1404, float 0.000000e+00), !dx.precise !20
  %1408 = call float @dx.op.binary.f32(i32 35, float %1405, float 0.000000e+00), !dx.precise !20
  %1409 = call float @dx.op.binary.f32(i32 35, float %1406, float 0.000000e+00), !dx.precise !20
  %1410 = fmul float %1407, %1407
  %1411 = fmul float %1408, %1408
  %1412 = fmul float %1409, %1409
  %1413 = fmul float %1407, %1410
  %1414 = fmul float %1408, %1411
  %1415 = fmul float %1409, %1412
  %1416 = call float @dx.op.dot3.f32(i32 55, float 0x3FDC457920000000, float 0x3FE17FFCE0000000, float 0x3F875198A0000000, float %1413, float %1414, float %1415), !dx.precise !20
  %1417 = call float @dx.op.binary.f32(i32 35, float %1416, float 0x3D71979980000000), !dx.precise !20
  %1418 = fdiv float %1413, %1417
  %1419 = fdiv float %1414, %1417
  %1420 = fdiv float %1415, %1417
  %1421 = fmul float %1401, %1401
  %1422 = fmul float %1402, %1402
  %1423 = fmul float %1403, %1403
  %1424 = fmul float %1401, %1421
  %1425 = fmul float %1402, %1422
  %1426 = fmul float %1403, %1423
  %1427 = fmul float %1385, %1424
  %1428 = fmul float %1385, %1425
  %1429 = fmul float %1385, %1426
  %1430 = fmul float %1394, 0x3FDDB4C860000000
  %1431 = fmul float %1430, %1418
  %1432 = fmul float %1430, %1419
  %1433 = fmul float %1430, %1420
  %1434 = call float @dx.op.binary.f32(i32 35, float %1431, float 0.000000e+00), !dx.precise !20
  %1435 = call float @dx.op.binary.f32(i32 35, float %1432, float 0.000000e+00), !dx.precise !20
  %1436 = call float @dx.op.binary.f32(i32 35, float %1433, float 0.000000e+00), !dx.precise !20
  %1437 = call float @dx.op.unary.f32(i32 23, float %1434), !dx.precise !20
  %1438 = call float @dx.op.unary.f32(i32 23, float %1435), !dx.precise !20
  %1439 = call float @dx.op.unary.f32(i32 23, float %1436), !dx.precise !20
  %1440 = fmul float %1437, 0x3FDAE147A0000000
  %1441 = fmul float %1438, 0x3FDAE147A0000000
  %1442 = fmul float %1439, 0x3FDAE147A0000000
  %1443 = call float @dx.op.unary.f32(i32 21, float %1440), !dx.precise !20
  %1444 = call float @dx.op.unary.f32(i32 21, float %1441), !dx.precise !20
  %1445 = call float @dx.op.unary.f32(i32 21, float %1442), !dx.precise !20
  %1446 = fmul float %1443, 4.000000e+02
  %1447 = fmul float %1444, 4.000000e+02
  %1448 = fmul float %1445, 4.000000e+02
  %1449 = fadd float %1443, 0x403B2147A0000000
  %1450 = fadd float %1444, 0x403B2147A0000000
  %1451 = fadd float %1445, 0x403B2147A0000000
  %1452 = fdiv float %1446, %1449
  %1453 = fdiv float %1447, %1450
  %1454 = fdiv float %1448, %1451
  %1455 = fadd float %1452, 0x3FB99999A0000000
  %1456 = fadd float %1453, 0x3FB99999A0000000
  %1457 = fadd float %1454, 0x3FB99999A0000000
  %1458 = fmul float %1456, 0x3FF1745D20000000
  %1459 = fsub float %1455, %1458
  %1460 = fmul float %1457, 0x3FB745D180000000
  %1461 = fadd float %1459, %1460
  %1462 = fadd float %1455, %1456
  %1463 = fmul float %1457, 2.000000e+00
  %1464 = fsub float %1462, %1463
  %1465 = fmul float %1464, 0x3FBC71C720000000
  %1466 = fmul float %1461, %1461
  %1467 = fmul float %1465, %1465
  %1468 = fadd float %1466, %1467
  %1469 = fmul float %1455, 2.000000e+00
  %1470 = fadd float %1469, %1456
  %1471 = fmul float %1457, 0x3FA99999A0000000
  %1472 = fadd float %1470, %1471
  %1473 = fadd float %1472, 0xBFD3851EC0000000
  %1474 = fmul float %1473, 0x3FF0013EC0000000
  %1475 = call float @dx.op.binary.f32(i32 35, float %1474, float 0x3EB0C6F7A0000000), !dx.precise !20
  %1476 = fmul float %1475, 0x3FA021A440000000
  %1477 = call float @dx.op.unary.f32(i32 23, float %1476), !dx.precise !20
  %1478 = fmul float %1477, 0x3FF23161A0000000
  %1479 = call float @dx.op.unary.f32(i32 21, float %1478), !dx.precise !20
  %1480 = fmul float %1479, 1.000000e+02
  %1481 = fcmp ogt float %1468, 0x3AF357C2A0000000
  br i1 %1481, label %1482, label %1532
; <label>:1482
  %1483 = call float @dx.op.unary.f32(i32 25, float %1468), !dx.precise !20
  %1484 = fmul float %1468, %1483
  %1485 = fmul float %1461, %1483
  %1486 = fmul float %1465, %1483
  %1487 = fmul float %1485, 2.000000e+00
  %1488 = fmul float %1485, %1487
  %1489 = fadd float %1488, -1.000000e+00
  %1490 = fmul float %1486, 2.000000e+00
  %1491 = fmul float %1485, %1490
  %1492 = fmul float %1489, 2.000000e+00
  %1493 = fadd float %1492, -1.000000e+00
  %1494 = fmul float %1485, %1493
  %1495 = fadd float %1492, 1.000000e+00
  %1496 = fmul float %1486, %1495
  %1497 = fmul float %1489, %1492
  %1498 = fadd float %1497, -1.000000e+00
  %1499 = fmul float %1491, 2.000000e+00
  %1500 = fmul float %1499, %1489
  %1501 = fmul float %1485, 0x3FC47AE140000000
  %1502 = fsub float 0x3FE9581060000000, %1501
  %1503 = fmul float %1489, 0x3FC0E56040000000
  %1504 = fadd float %1502, %1503
  %1505 = fmul float %1486, 0x3FD9EB8520000000
  %1506 = fsub float %1504, %1505
  %1507 = fmul float %1491, 0x3FB47AE140000000
  %1508 = fadd float %1507, %1506
  %1509 = fmul float %1485, 0x3FADCC6400000000
  %1510 = fsub float 1.000000e+00, %1509
  %1511 = fmul float %1489, 0x3F9A6B50C0000000
  %1512 = fsub float %1510, %1511
  %1513 = fmul float %1494, 0x3FC13DD980000000
  %1514 = fsub float %1512, %1513
  %1515 = fmul float %1498, 0x3F9D97F620000000
  %1516 = fadd float %1515, %1514
  %1517 = fmul float %1486, 0x3FC2E147A0000000
  %1518 = fsub float %1516, %1517
  %1519 = fmul float %1491, 0x3F9F8A0900000000
  %1520 = fsub float %1518, %1519
  %1521 = fmul float %1496, 0x3FA3B645A0000000
  %1522 = fadd float %1521, %1520
  %1523 = fmul float %1500, 0x3F83A92A40000000
  %1524 = fadd float %1523, %1522
  %1525 = fmul float %1524, 0x4045567FE0000000
  %1526 = fmul float %1484, %1525
  %1527 = call float @dx.op.binary.f32(i32 35, float %1526, float 0.000000e+00), !dx.precise !20
  %1528 = call float @dx.op.unary.f32(i32 23, float %1527), !dx.precise !20
  %1529 = fmul float %1528, 0x3FE2C8B440000000
  %1530 = call float @dx.op.unary.f32(i32 21, float %1529), !dx.precise !20
  %1531 = fmul float %1530, %1508
  br label %1532
; <label>:1532
  %1533 = phi float [ %1531, %1482 ], [ 0.000000e+00, %1392 ]
  %1534 = fadd float %1480, %1533
  %1535 = fmul float %1430, %1427
  %1536 = fmul float %1430, %1428
  %1537 = fmul float %1430, %1429
  %1538 = call float @dx.op.binary.f32(i32 35, float %1535, float 0.000000e+00), !dx.precise !20
  %1539 = call float @dx.op.binary.f32(i32 35, float %1536, float 0.000000e+00), !dx.precise !20
  %1540 = call float @dx.op.binary.f32(i32 35, float %1537, float 0.000000e+00), !dx.precise !20
  %1541 = call float @dx.op.unary.f32(i32 23, float %1538), !dx.precise !20
  %1542 = call float @dx.op.unary.f32(i32 23, float %1539), !dx.precise !20
  %1543 = call float @dx.op.unary.f32(i32 23, float %1540), !dx.precise !20
  %1544 = fmul float %1541, 0x3FDAE147A0000000
  %1545 = fmul float %1542, 0x3FDAE147A0000000
  %1546 = fmul float %1543, 0x3FDAE147A0000000
  %1547 = call float @dx.op.unary.f32(i32 21, float %1544), !dx.precise !20
  %1548 = call float @dx.op.unary.f32(i32 21, float %1545), !dx.precise !20
  %1549 = call float @dx.op.unary.f32(i32 21, float %1546), !dx.precise !20
  %1550 = fmul float %1547, 4.000000e+02
  %1551 = fmul float %1548, 4.000000e+02
  %1552 = fmul float %1549, 4.000000e+02
  %1553 = fadd float %1547, 0x403B2147A0000000
  %1554 = fadd float %1548, 0x403B2147A0000000
  %1555 = fadd float %1549, 0x403B2147A0000000
  %1556 = fdiv float %1550, %1553
  %1557 = fdiv float %1551, %1554
  %1558 = fdiv float %1552, %1555
  %1559 = fadd float %1556, 0x3FB99999A0000000
  %1560 = fadd float %1557, 0x3FB99999A0000000
  %1561 = fadd float %1558, 0x3FB99999A0000000
  %1562 = fmul float %1560, 0x3FF1745D20000000
  %1563 = fsub float %1559, %1562
  %1564 = fmul float %1561, 0x3FB745D180000000
  %1565 = fadd float %1563, %1564
  %1566 = fadd float %1559, %1560
  %1567 = fmul float %1561, 2.000000e+00
  %1568 = fsub float %1566, %1567
  %1569 = fmul float %1568, 0x3FBC71C720000000
  %1570 = fmul float %1565, %1565
  %1571 = fmul float %1569, %1569
  %1572 = fadd float %1570, %1571
  %1573 = fmul float %1559, 2.000000e+00
  %1574 = fadd float %1573, %1560
  %1575 = fmul float %1561, 0x3FA99999A0000000
  %1576 = fadd float %1574, %1575
  %1577 = fadd float %1576, 0xBFD3851EC0000000
  %1578 = fmul float %1577, 0x3FF0013EC0000000
  %1579 = call float @dx.op.binary.f32(i32 35, float %1578, float 0x3EB0C6F7A0000000), !dx.precise !20
  %1580 = fmul float %1579, 0x3FA021A440000000
  %1581 = call float @dx.op.unary.f32(i32 23, float %1580), !dx.precise !20
  %1582 = fmul float %1581, 0x3FF23161A0000000
  %1583 = call float @dx.op.unary.f32(i32 21, float %1582), !dx.precise !20
  %1584 = fmul float %1583, 1.000000e+02
  %1585 = fcmp ogt float %1572, 0x3AF357C2A0000000
  br i1 %1585, label %1586, label %1636
; <label>:1586
  %1587 = call float @dx.op.unary.f32(i32 25, float %1572), !dx.precise !20
  %1588 = fmul float %1572, %1587
  %1589 = fmul float %1565, %1587
  %1590 = fmul float %1569, %1587
  %1591 = fmul float %1589, 2.000000e+00
  %1592 = fmul float %1589, %1591
  %1593 = fadd float %1592, -1.000000e+00
  %1594 = fmul float %1590, 2.000000e+00
  %1595 = fmul float %1589, %1594
  %1596 = fmul float %1593, 2.000000e+00
  %1597 = fadd float %1596, -1.000000e+00
  %1598 = fmul float %1589, %1597
  %1599 = fadd float %1596, 1.000000e+00
  %1600 = fmul float %1590, %1599
  %1601 = fmul float %1593, %1596
  %1602 = fadd float %1601, -1.000000e+00
  %1603 = fmul float %1595, 2.000000e+00
  %1604 = fmul float %1603, %1593
  %1605 = fmul float %1589, 0x3FC47AE140000000
  %1606 = fsub float 0x3FE9581060000000, %1605
  %1607 = fmul float %1593, 0x3FC0E56040000000
  %1608 = fadd float %1606, %1607
  %1609 = fmul float %1590, 0x3FD9EB8520000000
  %1610 = fsub float %1608, %1609
  %1611 = fmul float %1595, 0x3FB47AE140000000
  %1612 = fadd float %1611, %1610
  %1613 = fmul float %1589, 0x3FADCC6400000000
  %1614 = fsub float 1.000000e+00, %1613
  %1615 = fmul float %1593, 0x3F9A6B50C0000000
  %1616 = fsub float %1614, %1615
  %1617 = fmul float %1598, 0x3FC13DD980000000
  %1618 = fsub float %1616, %1617
  %1619 = fmul float %1602, 0x3F9D97F620000000
  %1620 = fadd float %1619, %1618
  %1621 = fmul float %1590, 0x3FC2E147A0000000
  %1622 = fsub float %1620, %1621
  %1623 = fmul float %1595, 0x3F9F8A0900000000
  %1624 = fsub float %1622, %1623
  %1625 = fmul float %1600, 0x3FA3B645A0000000
  %1626 = fadd float %1625, %1624
  %1627 = fmul float %1604, 0x3F83A92A40000000
  %1628 = fadd float %1627, %1626
  %1629 = fmul float %1628, 0x4045567FE0000000
  %1630 = fmul float %1588, %1629
  %1631 = call float @dx.op.binary.f32(i32 35, float %1630, float 0.000000e+00), !dx.precise !20
  %1632 = call float @dx.op.unary.f32(i32 23, float %1631), !dx.precise !20
  %1633 = fmul float %1632, 0x3FE2C8B440000000
  %1634 = call float @dx.op.unary.f32(i32 21, float %1633), !dx.precise !20
  %1635 = fmul float %1634, %1612
  br label %1636
; <label>:1636
  %1637 = phi float [ %1635, %1586 ], [ 0.000000e+00, %1532 ]
  %1638 = fadd float %1584, %1637
  %1639 = fcmp ogt float %1534, %1638
  br i1 %1639, label %1640, label %1662
; <label>:1640
  %1641 = call float @dx.op.binary.f32(i32 35, float %1430, float 0.000000e+00), !dx.precise !20
  %1642 = call float @dx.op.unary.f32(i32 23, float %1641), !dx.precise !20
  %1643 = fmul float %1642, 0x3FDAE147A0000000
  %1644 = call float @dx.op.unary.f32(i32 21, float %1643), !dx.precise !20
  %1645 = fadd float %1644, 0x403B2147A0000000
  %1646 = fdiv float 0x4026CA08E0000000, %1645
  %1647 = call float @dx.op.binary.f32(i32 35, float %1638, float 0x3EB0C6F7A0000000), !dx.precise !20
  %1648 = fdiv float 1.000000e+00, %1647
  %1649 = fmul float %1584, 0x3FF23161A0000000
  %1650 = fmul float %1637, 0x3FE2C8B440000000
  %1651 = fadd float %1649, %1650
  %1652 = fmul float %1651, %1646
  %1653 = fmul float %1652, %1648
  %1654 = call float @dx.op.binary.f32(i32 35, float %1653, float 0x3FC3333340000000), !dx.precise !20
  %1655 = fdiv float 1.000000e+00, %1654
  %1656 = fmul float %1534, %1648
  %1657 = call float @dx.op.binary.f32(i32 35, float %1656, float 1.000000e+00), !dx.precise !20
  %1658 = call float @dx.op.unary.f32(i32 23, float %1657), !dx.precise !20
  %1659 = fmul float %1655, %1658
  %1660 = call float @dx.op.unary.f32(i32 21, float %1659), !dx.precise !20
  %1661 = fadd float %1660, -1.000000e+00
  br label %1662
; <label>:1662
  %1663 = phi float [ %1661, %1640 ], [ 0.000000e+00, %1636 ]
  %1664 = call float @dx.op.binary.f32(i32 35, float %1663, float 0.000000e+00), !dx.precise !20
  %1665 = fcmp ogt float %1664, 0.000000e+00
  br i1 %1665, label %1666, label %1677
; <label>:1666
  %1667 = call float @dx.op.binary.f32(i32 35, float %1389, float 0x3D71979980000000), !dx.precise !20
  %1668 = fdiv float %95, %1667
  %1669 = fadd float %1668, -1.000000e+00
  %1670 = fmul float %1664, %1669
  %1671 = fadd float %1664, %1669
  %1672 = fdiv float %1670, %1671
  %1673 = fadd float %1672, 1.000000e+00
  %1674 = fmul float %1382, %1673
  %1675 = fmul float %1383, %1673
  %1676 = fmul float %1384, %1673
  br label %1677
; <label>:1677
  %1678 = phi float [ %1674, %1666 ], [ %1382, %1662 ], [ %1382, %1387 ], [ %1382, %1381 ]
  %1679 = phi float [ %1675, %1666 ], [ %1383, %1662 ], [ %1383, %1387 ], [ %1383, %1381 ]
  %1680 = phi float [ %1676, %1666 ], [ %1384, %1662 ], [ %1384, %1387 ], [ %1384, %1381 ]
  %1681 = call float @dx.op.binary.f32(i32 35, float %1678, float 0.000000e+00), !dx.precise !20
  %1682 = call float @dx.op.binary.f32(i32 35, float %1679, float 0.000000e+00), !dx.precise !20
  %1683 = call float @dx.op.binary.f32(i32 35, float %1680, float 0.000000e+00), !dx.precise !20
  %1684 = call float @dx.op.binary.f32(i32 36, float %1681, float %95), !dx.precise !20
  %1685 = call float @dx.op.binary.f32(i32 36, float %1682, float %95), !dx.precise !20
  %1686 = call float @dx.op.binary.f32(i32 36, float %1683, float %95), !dx.precise !20
  %1687 = fmul float %133, %1684
  %1688 = call float @dx.op.tertiary.f32(i32 46, float %136, float %1685, float %1687), !dx.precise !20
  %1689 = call float @dx.op.tertiary.f32(i32 46, float %139, float %1686, float %1688), !dx.precise !20
  %1690 = fmul float %134, %1684
  %1691 = call float @dx.op.tertiary.f32(i32 46, float %137, float %1685, float %1690), !dx.precise !20
  %1692 = call float @dx.op.tertiary.f32(i32 46, float %140, float %1686, float %1691), !dx.precise !20
  %1693 = fmul float %135, %1684
  %1694 = call float @dx.op.tertiary.f32(i32 46, float %138, float %1685, float %1693), !dx.precise !20
  %1695 = call float @dx.op.tertiary.f32(i32 46, float %141, float %1686, float %1694), !dx.precise !20
  br label %1696
; <label>:1696
  %1697 = phi float [ %735, %734 ], [ %952, %951 ], [ %996, %994 ], [ %1689, %1677 ], [ 0.000000e+00, %371 ], [ 0.000000e+00, %936 ]
  %1698 = phi float [ %95, %734 ], [ %95, %951 ], [ %995, %994 ], [ %1692, %1677 ], [ 0.000000e+00, %371 ], [ 0.000000e+00, %936 ]
  %1699 = phi float [ %736, %734 ], [ %953, %951 ], [ %997, %994 ], [ %1695, %1677 ], [ 0.000000e+00, %371 ], [ 0.000000e+00, %936 ]
  %1700 = fmul float %1697, 0x3FFA91C200000000
  %1701 = call float @dx.op.tertiary.f32(i32 46, float 0xBFD42DCD80000000, float %1698, float %1700), !dx.precise !20
  %1702 = call float @dx.op.tertiary.f32(i32 46, float 0xBFCEE9C720000000, float %1699, float %1701), !dx.precise !20
  %1703 = fmul float %1697, 0xBFE51E1D40000000
  %1704 = call float @dx.op.tertiary.f32(i32 46, float 0x3FF9BBF8E0000000, float %1698, float %1703), !dx.precise !20
  %1705 = call float @dx.op.tertiary.f32(i32 46, float 0x3F91B6B900000000, float %1699, float %1704), !dx.precise !20
  %1706 = fmul float %1697, 0x3F826FF080000000
  %1707 = call float @dx.op.tertiary.f32(i32 46, float 0xBF6D384800000000, float %1698, float %1706), !dx.precise !20
  %1708 = call float @dx.op.tertiary.f32(i32 46, float 0x3FED3C90E0000000, float %1699, float %1707), !dx.precise !20
  %1709 = fmul float %1702, 4.800000e+01
  %1710 = fmul float %1705, 4.800000e+01
  %1711 = fmul float %1708, 4.800000e+01
  %1712 = fcmp ogt float %57, 0.000000e+00
  br i1 %1712, label %1713, label %1914
; <label>:1713
  %1714 = fmul float %1709, 0x3FE532D320000000
  %1715 = call float @dx.op.tertiary.f32(i32 46, float 0x3FC1270CC0000000, float %1710, float %1714), !dx.precise !20
  %1716 = call float @dx.op.tertiary.f32(i32 46, float 0x3FC3FDF540000000, float %1711, float %1715), !dx.precise !20
  %1717 = fmul float %1709, 0x3FD16C3200000000
  %1718 = call float @dx.op.tertiary.f32(i32 46, float 0x3FE59213E0000000, float %1710, float %1717), !dx.precise !20
  %1719 = call float @dx.op.tertiary.f32(i32 46, float 0x3FAB7D3140000000, float %1711, float %1718), !dx.precise !20
  %1720 = fmul float %1709, 0xBF76D571A0000000
  %1721 = call float @dx.op.tertiary.f32(i32 46, float 0x3F70A1FCE0000000, float %1710, float %1720), !dx.precise !20
  %1722 = call float @dx.op.tertiary.f32(i32 46, float 0x3FF02A5960000000, float %1711, float %1721), !dx.precise !20
  %1723 = fmul float %1716, 0x3FFB776740000000
  %1724 = call float @dx.op.tertiary.f32(i32 46, float 0xBFD6C34F60000000, float %1719, float %1723), !dx.precise !20
  %1725 = call float @dx.op.tertiary.f32(i32 46, float 0xBFD0372740000000, float %1722, float %1724), !dx.precise !20
  %1726 = fmul float %1716, 0xBFE5557A60000000
  %1727 = call float @dx.op.tertiary.f32(i32 46, float 0x3FF9DD1B60000000, float %1719, float %1726), !dx.precise !20
  %1728 = call float @dx.op.tertiary.f32(i32 46, float 0x3F9025A140000000, float %1722, float %1727), !dx.precise !20
  %1729 = fmul float %1716, 0x3F92102EC0000000
  %1730 = call float @dx.op.tertiary.f32(i32 46, float 0xBFA5E607A0000000, float %1719, float %1729), !dx.precise !20
  %1731 = call float @dx.op.tertiary.f32(i32 46, float 0x3FEE25B580000000, float %1722, float %1730), !dx.precise !20
  %1732 = fmul float %1725, 0x3FDA600000000000
  %1733 = call float @dx.op.tertiary.f32(i32 46, float 0x3FE0C40000000000, float %1728, float %1732), !dx.precise !20
  %1734 = call float @dx.op.tertiary.f32(i32 46, float 0x3FB0600000000000, float %1731, float %1733), !dx.precise !20
  %1735 = fmul float %1725, 0x3FC5580000000000
  %1736 = call float @dx.op.tertiary.f32(i32 46, float 0x3FE70E0000000000, float %1728, float %1735), !dx.precise !20
  %1737 = call float @dx.op.tertiary.f32(i32 46, float 0x3FBCE00000000000, float %1731, float %1736), !dx.precise !20
  %1738 = fmul float %1725, 0x3F98C00000000000
  %1739 = call float @dx.op.tertiary.f32(i32 46, float 0x3FB3500000000000, float %1728, float %1738), !dx.precise !20
  %1740 = call float @dx.op.tertiary.f32(i32 46, float 0x3FECD00000000000, float %1731, float %1739), !dx.precise !20
  %1741 = fmul float %1734, 0x4000AAAAA0000000
  %1742 = fmul float %1737, 0x4000AAAAA0000000
  %1743 = fmul float %1740, 0x4000AAAAA0000000
  %1744 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %1741), !dx.precise !20
  %1745 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %1742), !dx.precise !20
  %1746 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %1743), !dx.precise !20
  %1747 = call float @dx.op.binary.f32(i32 35, float %1744, float 0.000000e+00), !dx.precise !20
  %1748 = call float @dx.op.binary.f32(i32 35, float %1745, float 0.000000e+00), !dx.precise !20
  %1749 = call float @dx.op.binary.f32(i32 35, float %1746, float 0.000000e+00), !dx.precise !20
  %1750 = fmul float %1747, 0x3F1A36E2E0000000
  %1751 = fmul float %1748, 0x3F1A36E2E0000000
  %1752 = fmul float %1749, 0x3F1A36E2E0000000
  %1753 = call float @dx.op.unary.f32(i32 23, float %1750), !dx.precise !20
  %1754 = call float @dx.op.unary.f32(i32 23, float %1751), !dx.precise !20
  %1755 = call float @dx.op.unary.f32(i32 23, float %1752), !dx.precise !20
  %1756 = fmul float %1753, 0x3FC4640000000000
  %1757 = fmul float %1754, 0x3FC4640000000000
  %1758 = fmul float %1755, 0x3FC4640000000000
  %1759 = call float @dx.op.unary.f32(i32 21, float %1756), !dx.precise !20
  %1760 = call float @dx.op.unary.f32(i32 21, float %1757), !dx.precise !20
  %1761 = call float @dx.op.unary.f32(i32 21, float %1758), !dx.precise !20
  %1762 = fmul float %1759, 0x4032DA0000000000
  %1763 = fmul float %1760, 0x4032DA0000000000
  %1764 = fmul float %1761, 0x4032DA0000000000
  %1765 = fadd float %1762, 8.359375e-01
  %1766 = fadd float %1763, 8.359375e-01
  %1767 = fadd float %1764, 8.359375e-01
  %1768 = fmul float %1759, 1.868750e+01
  %1769 = fmul float %1760, 1.868750e+01
  %1770 = fmul float %1761, 1.868750e+01
  %1771 = fadd float %1768, 1.000000e+00
  %1772 = fadd float %1769, 1.000000e+00
  %1773 = fadd float %1770, 1.000000e+00
  %1774 = fdiv float %1765, %1771
  %1775 = fdiv float %1766, %1772
  %1776 = fdiv float %1767, %1773
  %1777 = call float @dx.op.unary.f32(i32 23, float %1774), !dx.precise !20
  %1778 = call float @dx.op.unary.f32(i32 23, float %1775), !dx.precise !20
  %1779 = call float @dx.op.unary.f32(i32 23, float %1776), !dx.precise !20
  %1780 = fmul float %1777, 7.884375e+01
  %1781 = fmul float %1778, 7.884375e+01
  %1782 = fmul float %1779, 7.884375e+01
  %1783 = call float @dx.op.unary.f32(i32 21, float %1780), !dx.precise !20
  %1784 = call float @dx.op.unary.f32(i32 21, float %1781), !dx.precise !20
  %1785 = call float @dx.op.unary.f32(i32 21, float %1782), !dx.precise !20
  %1786 = fmul float %1783, 5.000000e-01
  %1787 = call float @dx.op.tertiary.f32(i32 46, float 5.000000e-01, float %1784, float %1786), !dx.precise !20
  %1788 = call float @dx.op.tertiary.f32(i32 46, float 0.000000e+00, float %1785, float %1787), !dx.precise !20
  %1789 = fmul float %1783, 0x3FF9D20000000000
  %1790 = call float @dx.op.tertiary.f32(i32 46, float 0xC00A968000000000, float %1784, float %1789), !dx.precise !20
  %1791 = call float @dx.op.tertiary.f32(i32 46, float 0x3FFB5B0000000000, float %1785, float %1790), !dx.precise !20
  %1792 = fmul float %1783, 0x4011834000000000
  %1793 = call float @dx.op.tertiary.f32(i32 46, float 0xC010FB8000000000, float %1784, float %1792), !dx.precise !20
  %1794 = call float @dx.op.tertiary.f32(i32 46, float 0xBFC0F80000000000, float %1785, float %1793), !dx.precise !20
  %1795 = call float @dx.op.dot3.f32(i32 55, float %1709, float %1710, float %1711, float 0x3FD16C3200000000, float 0x3FE59213E0000000, float 0x3FAB7D3140000000), !dx.precise !20
  %1796 = call float @dx.op.binary.f32(i32 35, float 0x3E45798EE0000000, float %1795), !dx.precise !20
  %1797 = fdiv float %1796, 0x4013333340000000
  %1798 = call float @dx.op.unary.f32(i32 23, float %1797), !dx.precise !20
  %1799 = fsub float %67, %66
  %1800 = fsub float %1798, %66
  %1801 = fdiv float %1800, %1799
  %1802 = call float @dx.op.unary.f32(i32 7, float %1801), !dx.precise !20
  %1803 = fmul float %1802, 2.000000e+00
  %1804 = fsub float 3.000000e+00, %1803
  %1805 = fmul float %1802, %1804
  %1806 = fmul float %1802, %1805
  %1807 = fsub float %72, %71
  %1808 = fsub float %1798, %71
  %1809 = fdiv float %1808, %1807
  %1810 = call float @dx.op.unary.f32(i32 7, float %1809), !dx.precise !20
  %1811 = fmul float %1810, 2.000000e+00
  %1812 = fsub float 3.000000e+00, %1811
  %1813 = fmul float %1810, %1812
  %1814 = fmul float %1810, %1813
  %1815 = fsub float 1.000000e+00, %1814
  %1816 = fmul float %1806, %1815
  %1817 = fmul float %75, 0x3FD32E4120000000
  %1818 = fmul float %1791, %1791
  %1819 = fmul float %1794, %1794
  %1820 = fadd float %1818, %1819
  %1821 = call float @dx.op.unary.f32(i32 24, float %1820), !dx.precise !20
  %1822 = call float @dx.op.binary.f32(i32 35, float %1788, float %1817), !dx.precise !20
  %1823 = call float @dx.op.binary.f32(i32 35, float %1822, float 0x3F1A36E2E0000000), !dx.precise !20
  %1824 = fdiv float %1821, %1823
  %1825 = fsub float %62, %61
  %1826 = fsub float %1824, %61
  %1827 = fdiv float %1826, %1825
  %1828 = call float @dx.op.unary.f32(i32 7, float %1827), !dx.precise !20
  %1829 = fmul float %1828, 2.000000e+00
  %1830 = fsub float 3.000000e+00, %1829
  %1831 = fmul float %1828, %1830
  %1832 = fmul float %1828, %1831
  %1833 = fsub float 1.000000e+00, %1832
  %1834 = fmul float %57, %1816
  %1835 = fmul float %1834, %1833
  %1836 = fadd float %1835, 1.000000e+00
  %1837 = fmul float %1791, %1836
  %1838 = fmul float %1794, %1836
  %1839 = call float @dx.op.tertiary.f32(i32 46, float 0x3F81A19D60000000, float %1837, float %1788), !dx.precise !20
  %1840 = call float @dx.op.tertiary.f32(i32 46, float 0x3FBC6C7000000000, float %1838, float %1839), !dx.precise !20
  %1841 = call float @dx.op.tertiary.f32(i32 46, float 0xBF81A19D60000000, float %1837, float %1788), !dx.precise !20
  %1842 = call float @dx.op.tertiary.f32(i32 46, float 0xBFBC6C7000000000, float %1838, float %1841), !dx.precise !20
  %1843 = call float @dx.op.tertiary.f32(i32 46, float 0x3FE1EBC6E0000000, float %1837, float %1788), !dx.precise !20
  %1844 = call float @dx.op.tertiary.f32(i32 46, float 0xBFD48527E0000000, float %1838, float %1843), !dx.precise !20
  %1845 = call float @dx.op.unary.f32(i32 7, float %1840), !dx.precise !20
  %1846 = call float @dx.op.unary.f32(i32 7, float %1842), !dx.precise !20
  %1847 = call float @dx.op.unary.f32(i32 7, float %1844), !dx.precise !20
  %1848 = call float @dx.op.unary.f32(i32 23, float %1845), !dx.precise !20
  %1849 = call float @dx.op.unary.f32(i32 23, float %1846), !dx.precise !20
  %1850 = call float @dx.op.unary.f32(i32 23, float %1847), !dx.precise !20
  %1851 = fmul float %1848, 0x3F89F9B580000000
  %1852 = fmul float %1849, 0x3F89F9B580000000
  %1853 = fmul float %1850, 0x3F89F9B580000000
  %1854 = call float @dx.op.unary.f32(i32 21, float %1851), !dx.precise !20
  %1855 = call float @dx.op.unary.f32(i32 21, float %1852), !dx.precise !20
  %1856 = call float @dx.op.unary.f32(i32 21, float %1853), !dx.precise !20
  %1857 = fadd float %1854, -8.359375e-01
  %1858 = fadd float %1855, -8.359375e-01
  %1859 = fadd float %1856, -8.359375e-01
  %1860 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %1857), !dx.precise !20
  %1861 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %1858), !dx.precise !20
  %1862 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %1859), !dx.precise !20
  %1863 = fmul float %1854, 1.868750e+01
  %1864 = fmul float %1855, 1.868750e+01
  %1865 = fmul float %1856, 1.868750e+01
  %1866 = fsub float 0x4032DA0000000000, %1863
  %1867 = fsub float 0x4032DA0000000000, %1864
  %1868 = fsub float 0x4032DA0000000000, %1865
  %1869 = fdiv float %1860, %1866
  %1870 = fdiv float %1861, %1867
  %1871 = fdiv float %1862, %1868
  %1872 = call float @dx.op.unary.f32(i32 23, float %1869), !dx.precise !20
  %1873 = call float @dx.op.unary.f32(i32 23, float %1870), !dx.precise !20
  %1874 = call float @dx.op.unary.f32(i32 23, float %1871), !dx.precise !20
  %1875 = fmul float %1872, 0x40191C0D60000000
  %1876 = fmul float %1873, 0x40191C0D60000000
  %1877 = fmul float %1874, 0x40191C0D60000000
  %1878 = call float @dx.op.unary.f32(i32 21, float %1875), !dx.precise !20
  %1879 = call float @dx.op.unary.f32(i32 21, float %1876), !dx.precise !20
  %1880 = call float @dx.op.unary.f32(i32 21, float %1877), !dx.precise !20
  %1881 = fmul float %1878, 1.000000e+04
  %1882 = fmul float %1879, 1.000000e+04
  %1883 = fmul float %1880, 1.000000e+04
  %1884 = fmul float %1881, 0x400B7E2BA0000000
  %1885 = call float @dx.op.tertiary.f32(i32 46, float 0xC0040D36C0000000, float %1882, float %1884), !dx.precise !20
  %1886 = call float @dx.op.tertiary.f32(i32 46, float 0x3FB1E163C0000000, float %1883, float %1885), !dx.precise !20
  %1887 = fmul float %1881, 0xBFE9529260000000
  %1888 = call float @dx.op.tertiary.f32(i32 46, float 0x3FFFBCD3E0000000, float %1882, float %1887), !dx.precise !20
  %1889 = call float @dx.op.tertiary.f32(i32 46, float 0xBFC89C5520000000, float %1883, float %1888), !dx.precise !20
  %1890 = fmul float %1881, 0xBF9A929C40000000
  %1891 = call float @dx.op.tertiary.f32(i32 46, float 0xBFB95268C0000000, float %1882, float %1890), !dx.precise !20
  %1892 = call float @dx.op.tertiary.f32(i32 46, float 0x3FF1FF7100000000, float %1883, float %1891), !dx.precise !20
  %1893 = fmul float %1886, 0x3FE461F5E0000000
  %1894 = call float @dx.op.tertiary.f32(i32 46, float 0x3FC282CE80000000, float %1889, float %1893), !dx.precise !20
  %1895 = call float @dx.op.tertiary.f32(i32 46, float 0x3FC59DE440000000, float %1892, float %1894), !dx.precise !20
  %1896 = fmul float %1886, 0x3FD0D01480000000
  %1897 = call float @dx.op.tertiary.f32(i32 46, float 0x3FE5B22900000000, float %1889, float %1896), !dx.precise !20
  %1898 = call float @dx.op.tertiary.f32(i32 46, float 0x3FAE5CCB60000000, float %1892, float %1897), !dx.precise !20
  %1899 = fmul float %1886, 0.000000e+00
  %1900 = call float @dx.op.tertiary.f32(i32 46, float 0x3F9CBF1680000000, float %1889, float %1899), !dx.precise !20
  %1901 = call float @dx.op.tertiary.f32(i32 46, float 0x3FF0F9CB80000000, float %1892, float %1900), !dx.precise !20
  %1902 = fmul float %1895, 0x3FFA41A1C0000000
  %1903 = call float @dx.op.tertiary.f32(i32 46, float 0xBFD4C993C0000000, float %1898, float %1902), !dx.precise !20
  %1904 = call float @dx.op.tertiary.f32(i32 46, float 0xBFCE432A20000000, float %1901, float %1903), !dx.precise !20
  %1905 = fmul float %1895, 0xBFE53CB9E0000000
  %1906 = call float @dx.op.tertiary.f32(i32 46, float 0x3FF9D86600000000, float %1898, float %1905), !dx.precise !20
  %1907 = call float @dx.op.tertiary.f32(i32 46, float 0x3F91289380000000, float %1901, float %1906), !dx.precise !20
  %1908 = fmul float %1895, 0x3F8801A600000000
  %1909 = call float @dx.op.tertiary.f32(i32 46, float 0xBF80F76F00000000, float %1898, float %1908), !dx.precise !20
  %1910 = call float @dx.op.tertiary.f32(i32 46, float 0x3FEFA0EE40000000, float %1901, float %1909), !dx.precise !20
  %1911 = fdiv float %1904, 0x4000AAAAA0000000
  %1912 = fdiv float %1907, 0x4000AAAAA0000000
  %1913 = fdiv float %1910, 0x4000AAAAA0000000
  br label %1914
; <label>:1914
  %1915 = phi float [ %1911, %1713 ], [ %1709, %1696 ]
  %1916 = phi float [ %1912, %1713 ], [ %1710, %1696 ]
  %1917 = phi float [ %1913, %1713 ], [ %1711, %1696 ]
  %1918 = fdiv float %1915, 4.800000e+01
  %1919 = fdiv float %1916, 4.800000e+01
  %1920 = fdiv float %1917, 4.800000e+01
  br label %4819
; <label>:1921
  %1922 = icmp eq i32 %79, 3
  br i1 %1922, label %1923, label %2763
; <label>:1923
  %1924 = fdiv float %42, 0x3FEDC28F60000000
  %1925 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %2, i32 2)
  %1926 = extractvalue %dx.types.CBufRet.f32 %1925, 0
  %1927 = fmul float %1924, %1926
  %1928 = extractvalue %dx.types.CBufRet.f32 %86, 3
  %1929 = extractvalue %dx.types.CBufRet.f32 %86, 2
  %1930 = extractvalue %dx.types.CBufRet.f32 %86, 1
  %1931 = fmul float %39, 0x3FF8E76C80000000
  %1932 = fmul float %39, 0xC00A9E6A00000000
  %1933 = call float @dx.op.unary.f32(i32 21, float %1932), !dx.precise !20
  %1934 = fdiv float %85, %82
  %1935 = call float @dx.op.binary.f32(i32 35, float %1934, float 0x3FC70A45E0000000), !dx.precise !20
  %1936 = fdiv float %1935, 0x3FC70A3D80000000
  %1937 = call float @dx.op.unary.f32(i32 23, float %1936), !dx.precise !20
  %1938 = fmul float %1937, 0x3FD3441360000000
  %1939 = fdiv float 0x3FFD9999A0000000, %1938
  %1940 = call float @dx.op.binary.f32(i32 35, float %1939, float 1.000000e+00), !dx.precise !20
  %1941 = fdiv float 0x3FC70A3D80000000, %1935
  %1942 = call float @dx.op.unary.f32(i32 23, float %1941), !dx.precise !20
  %1943 = fmul float %1940, %1942
  %1944 = call float @dx.op.unary.f32(i32 21, float %1943), !dx.precise !20
  %1945 = fdiv float %1933, %1935
  %1946 = call float @dx.op.unary.f32(i32 23, float %1945), !dx.precise !20
  %1947 = fmul float %1940, %1946
  %1948 = call float @dx.op.unary.f32(i32 21, float %1947), !dx.precise !20
  %1949 = fsub float 1.000000e+00, %1948
  %1950 = fdiv float %1949, %1931
  %1951 = fdiv float %1933, 0x3FC70A3D80000000
  %1952 = call float @dx.op.unary.f32(i32 23, float %1951), !dx.precise !20
  %1953 = fmul float %1950, %1952
  %1954 = call float @dx.op.unary.f32(i32 21, float %1953), !dx.precise !20
  %1955 = fdiv float %1950, %1940
  %1956 = fsub float 1.000000e+00, %1944
  %1957 = fdiv float %1956, %1949
  %1958 = call float @dx.op.unary.f32(i32 23, float %1957), !dx.precise !20
  %1959 = fmul float %1955, %1958
  %1960 = call float @dx.op.unary.f32(i32 21, float %1959), !dx.precise !20
  %1961 = fmul float %1954, %1960
  %1962 = fmul float %88, %1961
  %1963 = call float @dx.op.binary.f32(i32 35, float %1930, float 0x3F1A36E2E0000000), !dx.precise !20
  %1964 = call float @dx.op.binary.f32(i32 35, float %1929, float 0.000000e+00), !dx.precise !20
  %1965 = call float @dx.op.binary.f32(i32 35, float %1928, float 0x3F1A36E2E0000000), !dx.precise !20
  %1966 = call float @dx.op.binary.f32(i32 35, float %1927, float 0.000000e+00), !dx.precise !20
  %1967 = fmul float %1966, 0x3FECCCCCC0000000
  %1968 = fmul float %1931, %1956
  %1969 = fdiv float %1968, %1949
  %1970 = fmul float %26, 0x40042C69E0000000
  %1971 = call float @dx.op.tertiary.f32(i32 46, float 0xBFF22566A0000000, float %29, float %1970), !dx.precise !20
  %1972 = call float @dx.op.tertiary.f32(i32 46, float 0xBFD8CDB440000000, float %32, float %1971), !dx.precise !20
  %1973 = fmul float %26, 0xBFD1B1D860000000
  %1974 = call float @dx.op.tertiary.f32(i32 46, float 0x3FF5F6A860000000, float %29, float %1973), !dx.precise !20
  %1975 = call float @dx.op.tertiary.f32(i32 46, float 0xBFB8A32140000000, float %32, float %1974), !dx.precise !20
  %1976 = fmul float %26, 0xBF8F7E8AA0000000
  %1977 = call float @dx.op.tertiary.f32(i32 46, float 0xBFC394B220000000, float %29, float %1976), !dx.precise !20
  %1978 = call float @dx.op.tertiary.f32(i32 46, float 0x3FF2B19360000000, float %32, float %1977), !dx.precise !20
  %1979 = call float @dx.op.binary.f32(i32 35, float %1965, float 0x3F1A36E2E0000000), !dx.precise !20
  %1980 = fmul float %1962, %1972
  %1981 = fmul float %1962, %1975
  %1982 = fmul float %1962, %1978
  %1983 = fmul float %1980, 0x3FD16EBFE0000000
  %1984 = call float @dx.op.tertiary.f32(i32 46, float 0x3FE4FC31E0000000, float %1981, float %1983), !dx.precise !20
  %1985 = call float @dx.op.tertiary.f32(i32 46, float 0x3FB2637240000000, float %1982, float %1984), !dx.precise !20
  %1986 = fmul float %1980, 0x3FB960B3A0000000
  %1987 = call float @dx.op.tertiary.f32(i32 46, float 0x3FE8E18B60000000, float %1981, float %1986), !dx.precise !20
  %1988 = call float @dx.op.tertiary.f32(i32 46, float 0x3FBF92F1E0000000, float %1982, float %1987), !dx.precise !20
  %1989 = fmul float %1980, 0x3F9B777640000000
  %1990 = call float @dx.op.tertiary.f32(i32 46, float 0x3FB7B49DE0000000, float %1981, float %1989), !dx.precise !20
  %1991 = call float @dx.op.tertiary.f32(i32 46, float 0x3FEC2DB0A0000000, float %1982, float %1990), !dx.precise !20
  %1992 = call float @dx.op.binary.f32(i32 35, float %1985, float 0.000000e+00), !dx.precise !20
  %1993 = call float @dx.op.binary.f32(i32 35, float %1988, float 0.000000e+00), !dx.precise !20
  %1994 = call float @dx.op.binary.f32(i32 35, float %1991, float 0.000000e+00), !dx.precise !20
  %1995 = fdiv float %1992, 0x3FC70A3D80000000
  %1996 = fdiv float %1993, 0x3FC70A3D80000000
  %1997 = fdiv float %1994, 0x3FC70A3D80000000
  %1998 = fcmp une float %1963, 1.000000e+00
  %1999 = fcmp une float %1964, 1.000000e+00
  %2000 = or i1 %1998, %1999
  br i1 %2000, label %2001, label %2080
; <label>:2001
  %2002 = call float @dx.op.dot3.f32(i32 55, float 0x3FE658ABA0000000, float 0x3FD34EA860000000, float 0.000000e+00, float %1995, float %1996, float %1997), !dx.precise !20
  %2003 = fmul float %2002, 0x3FC83385E0000000
  br i1 %1998, label %2004, label %2032
; <label>:2004
  %2005 = fdiv float %2003, 0x3FC83385E0000000
  %2006 = fcmp ogt float %2003, 0x3FC83385E0000000
  %2007 = call float @dx.op.unary.f32(i32 23, float %2005), !dx.precise !20
  br i1 %2006, label %2008, label %2011
; <label>:2008
  %2009 = fdiv float %2007, 0x40033952A0000000
  %2010 = call float @dx.op.unary.f32(i32 7, float %2009), !dx.precise !20
  br label %2011
; <label>:2011
  %2012 = phi float [ %2010, %2008 ], [ 0.000000e+00, %2004 ]
  %2013 = fmul float %2012, %2012
  %2014 = fmul float %2012, %2013
  %2015 = fmul float %2012, 6.000000e+00
  %2016 = fadd float %2015, -1.500000e+01
  %2017 = fmul float %2012, %2016
  %2018 = fadd float %2017, 1.000000e+01
  %2019 = fmul float %2014, %2018
  %2020 = fadd float %1963, -1.000000e+00
  %2021 = call float @dx.op.unary.f32(i32 6, float %2020), !dx.precise !20
  %2022 = fmul float %2007, %2021
  %2023 = call float @dx.op.unary.f32(i32 21, float %2022), !dx.precise !20
  %2024 = fcmp ogt float %1963, 1.000000e+00
  %2025 = fadd float %2023, -1.000000e+00
  %2026 = fmul float %2025, %2019
  %2027 = fadd float %2026, 1.000000e+00
  br i1 %2024, label %2028, label %2030
; <label>:2028
  %2029 = fmul float %2003, %2027
  br label %2032
; <label>:2030
  %2031 = fdiv float %2003, %2027
  br label %2032
; <label>:2032
  %2033 = phi float [ %2003, %2001 ], [ %2029, %2028 ], [ %2031, %2030 ]
  br i1 %1999, label %2034, label %2072
; <label>:2034
  %2035 = fdiv float %2033, 0x3FC83385E0000000
  %2036 = fcmp ogt float %2033, 0x3F883385E0000000
  br i1 %2036, label %2039, label %2037
; <label>:2037
  %2038 = call float @dx.op.unary.f32(i32 23, float %2035), !dx.precise !20
  br label %2043
; <label>:2039
  %2040 = call float @dx.op.unary.f32(i32 23, float %2035), !dx.precise !20
  %2041 = fmul float %2040, -2.500000e-01
  %2042 = call float @dx.op.unary.f32(i32 7, float %2041), !dx.precise !20
  br label %2043
; <label>:2043
  %2044 = phi float [ %2038, %2037 ], [ %2040, %2039 ]
  %2045 = phi float [ 1.000000e+00, %2037 ], [ %2042, %2039 ]
  %2046 = fmul float %2045, %2045
  %2047 = fmul float %2045, %2046
  %2048 = fmul float %2045, 6.000000e+00
  %2049 = fadd float %2048, -1.500000e+01
  %2050 = fmul float %2045, %2049
  %2051 = fadd float %2050, 1.000000e+01
  %2052 = fmul float %2047, %2051
  %2053 = fcmp ogt float %1964, 1.000000e+00
  br i1 %2053, label %2054, label %2061
; <label>:2054
  %2055 = fmul float %2033, 0x3FEEDB2640000000
  %2056 = fsub float 2.000000e+00, %1964
  %2057 = fmul float %2056, %2044
  %2058 = call float @dx.op.unary.f32(i32 21, float %2057), !dx.precise !20
  %2059 = fmul float %2058, 0x3F7BAF5A20000000
  %2060 = fadd float %2055, %2059
  br label %2067
; <label>:2061
  %2062 = fmul float %2033, 0x3FF0926CE0000000
  %2063 = fmul float %1964, %2044
  %2064 = call float @dx.op.unary.f32(i32 21, float %2063), !dx.precise !20
  %2065 = fmul float %2064, 0x3F7BAF5A20000000
  %2066 = fsub float %2062, %2065
  br label %2067
; <label>:2067
  %2068 = phi float [ %2060, %2054 ], [ %2066, %2061 ]
  %2069 = fsub float %2068, %2033
  %2070 = fmul float %2052, %2069
  %2071 = fadd float %2033, %2070
  br label %2072
; <label>:2072
  %2073 = phi float [ %2071, %2067 ], [ %2033, %2032 ]
  %2074 = fcmp une float %2003, 0.000000e+00
  br i1 %2074, label %2075, label %2080
; <label>:2075
  %2076 = fdiv float %2073, %2003
  %2077 = fmul float %1995, %2076
  %2078 = fmul float %1996, %2076
  %2079 = fmul float %1997, %2076
  br label %2080
; <label>:2080
  %2081 = phi float [ %2077, %2075 ], [ %1995, %2072 ], [ %1995, %1923 ]
  %2082 = phi float [ %2078, %2075 ], [ %1996, %2072 ], [ %1996, %1923 ]
  %2083 = phi float [ %2079, %2075 ], [ %1997, %2072 ], [ %1997, %1923 ]
  %2084 = fcmp une float %1967, %1979
  br i1 %2084, label %2085, label %2097
; <label>:2085
  %2086 = call float @dx.op.dot3.f32(i32 55, float 0x3FE658ABA0000000, float 0x3FD34EA860000000, float 0.000000e+00, float %2081, float %2082, float %2083), !dx.precise !20
  %2087 = fsub float %2081, %2086
  %2088 = fsub float %2082, %2086
  %2089 = fsub float %2083, %2086
  %2090 = fdiv float %1967, %1979
  %2091 = fmul float %2090, %2087
  %2092 = fmul float %2090, %2088
  %2093 = fmul float %2090, %2089
  %2094 = fadd float %2086, %2091
  %2095 = fadd float %2086, %2092
  %2096 = fadd float %2086, %2093
  br label %2097
; <label>:2097
  %2098 = phi float [ %2094, %2085 ], [ %2081, %2080 ]
  %2099 = phi float [ %2095, %2085 ], [ %2082, %2080 ]
  %2100 = phi float [ %2096, %2085 ], [ %2083, %2080 ]
  %2101 = fcmp oeq float %2098, 0.000000e+00
  %2102 = fcmp oeq float %2099, 0.000000e+00
  %2103 = fcmp oeq float %2100, 0.000000e+00
  %2104 = and i1 %2101, %2102
  %2105 = and i1 %2104, %2103
  br i1 %2105, label %2538, label %2106
; <label>:2106
  br i1 %2084, label %2107, label %2131
; <label>:2107
  %2108 = fcmp ole float %2098, 0.000000e+00
  %2109 = fcmp ole float %2099, 0.000000e+00
  %2110 = fcmp ole float %2100, 0.000000e+00
  %2111 = or i1 %2108, %2109
  %2112 = or i1 %2111, %2110
  br i1 %2112, label %2113, label %2135, !dx.controlflow.hints !29
; <label>:2113
  %2114 = call float @dx.op.binary.f32(i32 36, float %2099, float %2100), !dx.precise !20
  %2115 = call float @dx.op.binary.f32(i32 36, float %2098, float %2114), !dx.precise !20
  %2116 = fsub float %2098, %2115
  %2117 = fsub float %2099, %2115
  %2118 = fsub float %2100, %2115
  %2119 = fsub float 1.000000e+00, %2115
  %2120 = fdiv float %2116, %2119
  %2121 = fdiv float %2117, %2119
  %2122 = fdiv float %2118, %2119
  %2123 = fsub float -0.000000e+00, %2115
  %2124 = call float @dx.op.binary.f32(i32 35, float %2123, float 0.000000e+00), !dx.precise !20
  %2125 = fadd float %2120, %2124
  %2126 = fadd float %2121, %2124
  %2127 = fadd float %2122, %2124
  %2128 = call float @dx.op.binary.f32(i32 35, float %2125, float 0x3810000000000000), !dx.precise !20
  %2129 = call float @dx.op.binary.f32(i32 35, float %2126, float 0x3810000000000000), !dx.precise !20
  %2130 = call float @dx.op.binary.f32(i32 35, float %2127, float 0x3810000000000000), !dx.precise !20
  br label %2135
; <label>:2131
  %2132 = call float @dx.op.binary.f32(i32 35, float %2098, float 0x3810000000000000), !dx.precise !20
  %2133 = call float @dx.op.binary.f32(i32 35, float %2099, float 0x3810000000000000), !dx.precise !20
  %2134 = call float @dx.op.binary.f32(i32 35, float %2100, float 0x3810000000000000), !dx.precise !20
  br label %2135
; <label>:2135
  %2136 = phi float [ %2128, %2113 ], [ %2098, %2107 ], [ %2132, %2131 ]
  %2137 = phi float [ %2129, %2113 ], [ %2099, %2107 ], [ %2133, %2131 ]
  %2138 = phi float [ %2130, %2113 ], [ %2100, %2107 ], [ %2134, %2131 ]
  %2139 = fmul float %1969, %1979
  %2140 = call float @dx.op.unary.f32(i32 21, float %1942), !dx.precise !20
  %2141 = fsub float 1.000000e+00, %2140
  %2142 = fdiv float %2139, %2141
  %2143 = fcmp olt float %2136, %2137
  br i1 %2143, label %2144, label %2145
; <label>:2144
  br label %2145
; <label>:2145
  %2146 = phi float [ 0xC001948840000000, %2144 ], [ 0x4008BE1FE0000000, %2135 ]
  %2147 = phi float [ 0x3FF6801160000000, %2144 ], [ 0xBFCEF7E420000000, %2135 ]
  %2148 = phi float [ 0x3FA312CA40000000, %2144 ], [ 0xBFAB5DBE00000000, %2135 ]
  %2149 = phi float [ 0x4008BE1FE0000000, %2144 ], [ 0xC001948840000000, %2135 ]
  %2150 = phi float [ 0xBFCEF7E420000000, %2144 ], [ 0x3FF6801160000000, %2135 ]
  %2151 = phi float [ 0xBFAB5DBE00000000, %2144 ], [ 0x3FA312CA40000000, %2135 ]
  %2152 = phi float [ %2137, %2144 ], [ %2136, %2135 ]
  %2153 = phi float [ %2136, %2144 ], [ %2137, %2135 ]
  %2154 = phi float [ 0x3FD34EA860000000, %2144 ], [ 0x3FE658ABA0000000, %2135 ]
  %2155 = phi float [ 0x3FE658ABA0000000, %2144 ], [ 0x3FD34EA860000000, %2135 ]
  %2156 = fcmp olt float %2152, %2138
  br i1 %2156, label %2157, label %2158
; <label>:2157
  br label %2158
; <label>:2158
  %2159 = phi float [ 0x3FBACD0EC0000000, %2157 ], [ %2146, %2145 ]
  %2160 = phi float [ 0xBFC508A8A0000000, %2157 ], [ %2147, %2145 ]
  %2161 = phi float [ 0x3FF04257C0000000, %2157 ], [ %2148, %2145 ]
  %2162 = phi float [ %2146, %2157 ], [ 0x3FBACD0EC0000000, %2145 ]
  %2163 = phi float [ %2147, %2157 ], [ 0xBFC508A8A0000000, %2145 ]
  %2164 = phi float [ %2148, %2157 ], [ 0x3FF04257C0000000, %2145 ]
  %2165 = phi float [ %2138, %2157 ], [ %2152, %2145 ]
  %2166 = phi float [ %2152, %2157 ], [ %2138, %2145 ]
  %2167 = phi float [ 0.000000e+00, %2157 ], [ %2154, %2145 ]
  %2168 = phi float [ %2154, %2157 ], [ 0.000000e+00, %2145 ]
  %2169 = fdiv float 1.000000e+00, %2165
  %2170 = fmul float %2153, %2169
  %2171 = fmul float %2166, %2169
  %2172 = fmul float %2155, %2170
  %2173 = fadd float %2167, %2172
  %2174 = fmul float %2168, %2171
  %2175 = fadd float %2174, %2173
  %2176 = fmul float %2165, %2175
  %2177 = fcmp ogt float %2176, 0x39B4484C00000000
  %2178 = fcmp olt float %2176, 0x46293E5940000000
  %2179 = and i1 %2177, %2178
  br i1 %2179, label %2180, label %2182
; <label>:2180
  %2181 = call float @dx.op.unary.f32(i32 23, float %2176), !dx.precise !20
  br label %2186
; <label>:2182
  %2183 = call float @dx.op.unary.f32(i32 23, float %2175), !dx.precise !20
  %2184 = call float @dx.op.unary.f32(i32 23, float %2165), !dx.precise !20
  %2185 = fadd float %2183, %2184
  br label %2186
; <label>:2186
  %2187 = phi float [ %2181, %2180 ], [ %2185, %2182 ]
  %2188 = call float @dx.op.unary.f32(i32 23, float %2140), !dx.precise !20
  %2189 = call float @dx.op.unary.f32(i32 23, float %2141), !dx.precise !20
  %2190 = fsub float %2188, %2189
  %2191 = fmul float %2142, %2187
  %2192 = fadd float %2191, %2190
  %2193 = call float @dx.op.unary.f32(i32 6, float %2192), !dx.precise !20
  %2194 = fsub float -0.000000e+00, %2193
  %2195 = call float @dx.op.unary.f32(i32 21, float %2194), !dx.precise !20
  %2196 = fadd float %2195, 1.000000e+00
  %2197 = fdiv float 1.000000e+00, %2196
  %2198 = fmul float %2195, %2197
  %2199 = fcmp oge float %2192, 0.000000e+00
  %2200 = select i1 %2199, float %2197, float %2198
  %2201 = fcmp oeq float %2200, 0.000000e+00
  %2202 = fcmp oeq float %2200, 1.000000e+00
  %2203 = or i1 %2201, %2202
  br i1 %2203, label %2204, label %2206
; <label>:2204
  %2205 = fmul float %1935, %2200
  br label %2538
; <label>:2206
  %2207 = select i1 %2199, float %2198, float %2197
  %2208 = fmul float %2142, %2207
  %2209 = fcmp oge float %2170, 0x3810000000000000
  %2210 = fcmp oge float %2171, 0x3810000000000000
  %2211 = and i1 %2209, %2210
  br i1 %2211, label %2212, label %2215
; <label>:2212
  %2213 = call float @dx.op.unary.f32(i32 23, float %2170), !dx.precise !20
  %2214 = call float @dx.op.unary.f32(i32 23, float %2171), !dx.precise !20
  br label %2221
; <label>:2215
  %2216 = call float @dx.op.unary.f32(i32 23, float %2153), !dx.precise !20
  %2217 = call float @dx.op.unary.f32(i32 23, float %2166), !dx.precise !20
  %2218 = call float @dx.op.unary.f32(i32 23, float %2165), !dx.precise !20
  %2219 = fsub float %2216, %2218
  %2220 = fsub float %2217, %2218
  br label %2221
; <label>:2221
  %2222 = phi float [ %2213, %2212 ], [ %2219, %2215 ]
  %2223 = phi float [ %2214, %2212 ], [ %2220, %2215 ]
  %2224 = fmul float %2208, %2222
  %2225 = fmul float %2208, %2223
  %2226 = call float @dx.op.unary.f32(i32 21, float %2224), !dx.precise !20
  %2227 = call float @dx.op.unary.f32(i32 21, float %2225), !dx.precise !20
  %2228 = fmul float %2155, %2226
  %2229 = fadd float %2167, %2228
  %2230 = fmul float %2168, %2227
  %2231 = fadd float %2229, %2230
  %2232 = fcmp ogt float %2231, 0x3BC79CA100000000
  br i1 %2232, label %2233, label %2250, !dx.controlflow.hints !30
; <label>:2233
  %2234 = fdiv float %2200, %2231
  %2235 = fmul float %2149, %2226
  %2236 = fmul float %2150, %2226
  %2237 = fmul float %2151, %2226
  %2238 = fadd float %2159, %2235
  %2239 = fadd float %2160, %2236
  %2240 = fadd float %2161, %2237
  %2241 = fmul float %2162, %2227
  %2242 = fmul float %2163, %2227
  %2243 = fmul float %2164, %2227
  %2244 = fadd float %2238, %2241
  %2245 = fadd float %2239, %2242
  %2246 = fadd float %2240, %2243
  %2247 = fmul float %2244, %2234
  %2248 = fmul float %2245, %2234
  %2249 = fmul float %2246, %2234
  br label %2306
; <label>:2250
  %2251 = fcmp ogt float %2167, 0.000000e+00
  br i1 %2251, label %2252, label %2254
; <label>:2252
  %2253 = call float @dx.op.unary.f32(i32 23, float %2167), !dx.precise !20
  br label %2254
; <label>:2254
  %2255 = phi float [ %2253, %2252 ], [ 0xC7EFFFFFE0000000, %2250 ]
  %2256 = call float @dx.op.unary.f32(i32 23, float %2155), !dx.precise !20
  %2257 = fcmp ogt float %2168, 0.000000e+00
  br i1 %2257, label %2258, label %2260
; <label>:2258
  %2259 = call float @dx.op.unary.f32(i32 23, float %2168), !dx.precise !20
  br label %2260
; <label>:2260
  %2261 = phi float [ %2259, %2258 ], [ 0xC7EFFFFFE0000000, %2254 ]
  %2262 = fadd float %2255, 0.000000e+00
  %2263 = fadd float %2224, %2256
  %2264 = fadd float %2225, %2261
  %2265 = call float @dx.op.binary.f32(i32 35, float %2263, float %2264), !dx.precise !20
  %2266 = call float @dx.op.binary.f32(i32 35, float %2262, float %2265), !dx.precise !20
  %2267 = fsub float %2262, %2266
  %2268 = fsub float %2263, %2266
  %2269 = fsub float %2264, %2266
  %2270 = call float @dx.op.unary.f32(i32 21, float %2267), !dx.precise !20
  %2271 = call float @dx.op.unary.f32(i32 21, float %2268), !dx.precise !20
  %2272 = call float @dx.op.unary.f32(i32 21, float %2269), !dx.precise !20
  %2273 = fadd float %2270, %2271
  %2274 = fadd float %2273, %2272
  %2275 = call float @dx.op.binary.f32(i32 36, float %2192, float 0.000000e+00), !dx.precise !20
  %2276 = call float @dx.op.unary.f32(i32 23, float %2196), !dx.precise !20
  %2277 = fsub float %2275, %2276
  %2278 = fadd float %2277, 0.000000e+00
  %2279 = fadd float %2224, %2277
  %2280 = fadd float %2225, %2277
  %2281 = fsub float %2278, %2266
  %2282 = fsub float %2279, %2266
  %2283 = fsub float %2280, %2266
  %2284 = call float @dx.op.unary.f32(i32 23, float %2274), !dx.precise !20
  %2285 = fsub float %2281, %2284
  %2286 = fsub float %2282, %2284
  %2287 = fsub float %2283, %2284
  %2288 = call float @dx.op.unary.f32(i32 21, float %2285), !dx.precise !20
  %2289 = call float @dx.op.unary.f32(i32 21, float %2286), !dx.precise !20
  %2290 = call float @dx.op.unary.f32(i32 21, float %2287), !dx.precise !20
  %2291 = fmul float %2159, %2288
  %2292 = fmul float %2160, %2288
  %2293 = fmul float %2161, %2288
  %2294 = fmul float %2149, %2289
  %2295 = fmul float %2150, %2289
  %2296 = fmul float %2151, %2289
  %2297 = fadd float %2291, %2294
  %2298 = fadd float %2292, %2295
  %2299 = fadd float %2293, %2296
  %2300 = fmul float %2162, %2290
  %2301 = fmul float %2163, %2290
  %2302 = fmul float %2164, %2290
  %2303 = fadd float %2297, %2300
  %2304 = fadd float %2298, %2301
  %2305 = fadd float %2299, %2302
  br label %2306
; <label>:2306
  %2307 = phi float [ %2247, %2233 ], [ %2303, %2260 ]
  %2308 = phi float [ %2248, %2233 ], [ %2304, %2260 ]
  %2309 = phi float [ %2249, %2233 ], [ %2305, %2260 ]
  %2310 = call float @dx.op.binary.f32(i32 35, float %2308, float %2309), !dx.precise !20
  %2311 = call float @dx.op.binary.f32(i32 35, float %2307, float %2310), !dx.precise !20
  %2312 = fsub float %2311, %2200
  %2313 = fcmp ogt float %2312, 0.000000e+00
  br i1 %2313, label %2314, label %2519, !dx.controlflow.hints !31
; <label>:2314
  %2315 = fsub float 1.000000e+00, %2200
  %2316 = call float @dx.op.binary.f32(i32 35, float %2315, float 0.000000e+00), !dx.precise !20
  %2317 = fcmp ogt float %2316, 0.000000e+00
  br i1 %2317, label %2318, label %2328
; <label>:2318
  %2319 = call float @dx.op.binary.f32(i32 35, float %2312, float %2316), !dx.precise !20
  %2320 = fdiv float %2312, %2319
  %2321 = fdiv float %2316, %2319
  %2322 = fmul float %2316, %2320
  %2323 = fmul float %2320, %2320
  %2324 = fmul float %2321, %2321
  %2325 = fadd float %2323, %2324
  %2326 = call float @dx.op.unary.f32(i32 25, float %2325), !dx.precise !20
  %2327 = fmul float %2322, %2326
  br label %2328
; <label>:2328
  %2329 = phi float [ %2327, %2318 ], [ 0.000000e+00, %2314 ]
  %2330 = call float @dx.op.binary.f32(i32 35, float %2200, float 0x380B38FB80000000), !dx.precise !20
  %2331 = fdiv float 1.000000e+00, %2330
  %2332 = fmul float %2329, %2331
  %2333 = fadd float %2332, 1.000000e+00
  %2334 = fmul float %2200, 0x3F1A36E2E0000000
  %2335 = fcmp ogt float %2312, %2334
  %2336 = fcmp ogt float %2200, 0x3D71979980000000
  %2337 = and i1 %2336, %2335
  br i1 %2337, label %2338, label %2347
; <label>:2338
  %2339 = call float @dx.op.binary.f32(i32 35, float %2333, float 0x3D71979980000000), !dx.precise !20
  %2340 = call float @dx.op.unary.f32(i32 23, float %2339), !dx.precise !20
  %2341 = fmul float %2311, %2331
  %2342 = call float @dx.op.unary.f32(i32 23, float %2341), !dx.precise !20
  %2343 = call float @dx.op.binary.f32(i32 35, float %2342, float 0x3E7AD7F2A0000000), !dx.precise !20
  %2344 = fdiv float %2340, %2343
  %2345 = call float @dx.op.binary.f32(i32 35, float %2344, float 0.000000e+00), !dx.precise !20
  %2346 = call float @dx.op.binary.f32(i32 36, float %2345, float 1.000000e+00), !dx.precise !20
  br label %2350
; <label>:2347
  %2348 = fdiv float %2329, %2312
  %2349 = call float @dx.op.unary.f32(i32 7, float %2348), !dx.precise !20
  br label %2350
; <label>:2350
  %2351 = phi float [ %2346, %2338 ], [ %2349, %2347 ]
  %2352 = fmul float %2224, %2351
  %2353 = fmul float %2225, %2351
  %2354 = call float @dx.op.unary.f32(i32 21, float %2352), !dx.precise !20
  %2355 = call float @dx.op.unary.f32(i32 21, float %2353), !dx.precise !20
  %2356 = fmul float %2155, %2354
  %2357 = fadd float %2167, %2356
  %2358 = fmul float %2168, %2355
  %2359 = fadd float %2357, %2358
  %2360 = fcmp ogt float %2359, 0x3BC79CA100000000
  br i1 %2360, label %2361, label %2432, !dx.controlflow.hints !32
; <label>:2361
  %2362 = fmul float %2149, %2354
  %2363 = fmul float %2150, %2354
  %2364 = fmul float %2151, %2354
  %2365 = fadd float %2159, %2362
  %2366 = fadd float %2160, %2363
  %2367 = fadd float %2161, %2364
  %2368 = fmul float %2162, %2355
  %2369 = fmul float %2163, %2355
  %2370 = fmul float %2164, %2355
  %2371 = fadd float %2365, %2368
  %2372 = fadd float %2366, %2369
  %2373 = fadd float %2367, %2370
  %2374 = fmul float %2333, %2359
  %2375 = fsub float %2371, %2374
  %2376 = fsub float %2372, %2374
  %2377 = fsub float %2373, %2374
  %2378 = fcmp ogt float %2376, %2375
  %2379 = select i1 %2378, float %2376, float %2375
  %2380 = select i1 %2378, float %2150, float %2149
  %2381 = select i1 %2378, float %2163, float %2162
  %2382 = fcmp ogt float %2377, %2379
  %2383 = select i1 %2382, float %2377, float %2379
  %2384 = select i1 %2382, float %2151, float %2380
  %2385 = select i1 %2382, float %2164, float %2381
  %2386 = fmul float %2155, %2333
  %2387 = fsub float %2384, %2386
  %2388 = fmul float %2168, %2333
  %2389 = fsub float %2385, %2388
  %2390 = fmul float %2224, %2354
  %2391 = fmul float %2225, %2355
  %2392 = fmul float %2390, %2387
  %2393 = fmul float %2391, %2389
  %2394 = fadd float %2392, %2393
  %2395 = fmul float %2224, %2390
  %2396 = fmul float %2395, %2387
  %2397 = fmul float %2225, %2391
  %2398 = fmul float %2397, %2389
  %2399 = fadd float %2396, %2398
  %2400 = fcmp ogt float %2394, 0.000000e+00
  br i1 %2400, label %2401, label %2432
; <label>:2401
  %2402 = fmul float %2394, %2394
  %2403 = fmul float %2383, 2.000000e+00
  %2404 = fmul float %2403, %2399
  %2405 = fsub float %2402, %2404
  %2406 = fcmp ult float %2405, 0.000000e+00
  br i1 %2406, label %2425, label %2407
; <label>:2407
  %2408 = call float @dx.op.unary.f32(i32 24, float %2405), !dx.precise !20
  %2409 = fadd float %2394, %2408
  %2410 = fcmp ogt float %2383, 0.000000e+00
  %2411 = fcmp olt float %2399, 0.000000e+00
  %2412 = and i1 %2410, %2411
  br i1 %2412, label %2413, label %2418
; <label>:2413
  %2414 = fmul float %2394, 2.000000e+00
  %2415 = call float @dx.op.binary.f32(i32 35, float %2408, float 0x39B4484C00000000), !dx.precise !20
  %2416 = fdiv float %2414, %2415
  %2417 = call float @dx.op.unary.f32(i32 7, float %2416), !dx.precise !20
  br label %2418
; <label>:2418
  %2419 = phi float [ %2417, %2413 ], [ 1.000000e+00, %2407 ]
  %2420 = fcmp ogt float %2409, 0x39B4484C00000000
  br i1 %2420, label %2421, label %2428
; <label>:2421
  %2422 = fmul float %2383, 0x4007154760000000
  %2423 = fmul float %2422, %2419
  %2424 = fdiv float %2423, %2409
  br label %2428
; <label>:2425
  %2426 = fmul float %2394, 0x3FF7154760000000
  %2427 = fdiv float %2426, %2399
  br label %2428
; <label>:2428
  %2429 = phi float [ %2427, %2425 ], [ %2424, %2421 ], [ 0.000000e+00, %2418 ]
  %2430 = fsub float %2351, %2429
  %2431 = call float @dx.op.unary.f32(i32 7, float %2430), !dx.precise !20
  br label %2432
; <label>:2432
  %2433 = phi float [ %2431, %2428 ], [ %2351, %2361 ], [ %2351, %2350 ]
  %2434 = fadd float %2433, -1.000000e+00
  %2435 = fadd float %2434, 1.000000e+00
  %2436 = fmul float %2224, %2435
  %2437 = fmul float %2225, %2435
  %2438 = call float @dx.op.unary.f32(i32 21, float %2436), !dx.precise !20
  %2439 = call float @dx.op.unary.f32(i32 21, float %2437), !dx.precise !20
  %2440 = fmul float %2155, %2438
  %2441 = fadd float %2167, %2440
  %2442 = fmul float %2168, %2439
  %2443 = fadd float %2441, %2442
  %2444 = fcmp ogt float %2443, 0x3BC79CA100000000
  br i1 %2444, label %2445, label %2462, !dx.controlflow.hints !33
; <label>:2445
  %2446 = fdiv float %2200, %2443
  %2447 = fmul float %2149, %2438
  %2448 = fmul float %2150, %2438
  %2449 = fmul float %2151, %2438
  %2450 = fadd float %2159, %2447
  %2451 = fadd float %2160, %2448
  %2452 = fadd float %2161, %2449
  %2453 = fmul float %2162, %2439
  %2454 = fmul float %2163, %2439
  %2455 = fmul float %2164, %2439
  %2456 = fadd float %2450, %2453
  %2457 = fadd float %2451, %2454
  %2458 = fadd float %2452, %2455
  %2459 = fmul float %2456, %2446
  %2460 = fmul float %2457, %2446
  %2461 = fmul float %2458, %2446
  br label %2519
; <label>:2462
  %2463 = fcmp ogt float %2167, 0.000000e+00
  br i1 %2463, label %2464, label %2466
; <label>:2464
  %2465 = call float @dx.op.unary.f32(i32 23, float %2167), !dx.precise !20
  br label %2466
; <label>:2466
  %2467 = phi float [ %2465, %2464 ], [ 0xC7EFFFFFE0000000, %2462 ]
  %2468 = call float @dx.op.unary.f32(i32 23, float %2155), !dx.precise !20
  %2469 = fcmp ogt float %2168, 0.000000e+00
  br i1 %2469, label %2470, label %2472
; <label>:2470
  %2471 = call float @dx.op.unary.f32(i32 23, float %2168), !dx.precise !20
  br label %2472
; <label>:2472
  %2473 = phi float [ %2471, %2470 ], [ 0xC7EFFFFFE0000000, %2466 ]
  %2474 = fmul float %2435, 0.000000e+00
  %2475 = fadd float %2474, %2467
  %2476 = fadd float %2436, %2468
  %2477 = fadd float %2437, %2473
  %2478 = call float @dx.op.binary.f32(i32 35, float %2476, float %2477), !dx.precise !20
  %2479 = call float @dx.op.binary.f32(i32 35, float %2475, float %2478), !dx.precise !20
  %2480 = fsub float %2475, %2479
  %2481 = fsub float %2476, %2479
  %2482 = fsub float %2477, %2479
  %2483 = call float @dx.op.unary.f32(i32 21, float %2480), !dx.precise !20
  %2484 = call float @dx.op.unary.f32(i32 21, float %2481), !dx.precise !20
  %2485 = call float @dx.op.unary.f32(i32 21, float %2482), !dx.precise !20
  %2486 = fadd float %2483, %2484
  %2487 = fadd float %2486, %2485
  %2488 = call float @dx.op.binary.f32(i32 36, float %2192, float 0.000000e+00), !dx.precise !20
  %2489 = call float @dx.op.unary.f32(i32 23, float %2196), !dx.precise !20
  %2490 = fsub float %2488, %2489
  %2491 = fadd float %2474, %2490
  %2492 = fadd float %2436, %2490
  %2493 = fadd float %2437, %2490
  %2494 = fsub float %2491, %2479
  %2495 = fsub float %2492, %2479
  %2496 = fsub float %2493, %2479
  %2497 = call float @dx.op.unary.f32(i32 23, float %2487), !dx.precise !20
  %2498 = fsub float %2494, %2497
  %2499 = fsub float %2495, %2497
  %2500 = fsub float %2496, %2497
  %2501 = call float @dx.op.unary.f32(i32 21, float %2498), !dx.precise !20
  %2502 = call float @dx.op.unary.f32(i32 21, float %2499), !dx.precise !20
  %2503 = call float @dx.op.unary.f32(i32 21, float %2500), !dx.precise !20
  %2504 = fmul float %2159, %2501
  %2505 = fmul float %2160, %2501
  %2506 = fmul float %2161, %2501
  %2507 = fmul float %2149, %2502
  %2508 = fmul float %2150, %2502
  %2509 = fmul float %2151, %2502
  %2510 = fadd float %2504, %2507
  %2511 = fadd float %2505, %2508
  %2512 = fadd float %2506, %2509
  %2513 = fmul float %2162, %2503
  %2514 = fmul float %2163, %2503
  %2515 = fmul float %2164, %2503
  %2516 = fadd float %2510, %2513
  %2517 = fadd float %2511, %2514
  %2518 = fadd float %2512, %2515
  br label %2519
; <label>:2519
  %2520 = phi float [ %2459, %2445 ], [ %2516, %2472 ], [ %2307, %2306 ]
  %2521 = phi float [ %2460, %2445 ], [ %2517, %2472 ], [ %2308, %2306 ]
  %2522 = phi float [ %2461, %2445 ], [ %2518, %2472 ], [ %2309, %2306 ]
  %2523 = call float @dx.op.unary.f32(i32 7, float %2520), !dx.precise !20
  %2524 = call float @dx.op.unary.f32(i32 7, float %2521), !dx.precise !20
  %2525 = call float @dx.op.unary.f32(i32 7, float %2522), !dx.precise !20
  %2526 = fmul float %2523, 0x3FFA915F00000000
  %2527 = call float @dx.op.tertiary.f32(i32 46, float 0xBFE2CDF4C0000000, float %2524, float %2526), !dx.precise !20
  %2528 = call float @dx.op.tertiary.f32(i32 46, float 0xBFB2A64B00000000, float %2525, float %2527), !dx.precise !20
  %2529 = fmul float %2523, 0xBFBFE28B00000000
  %2530 = call float @dx.op.tertiary.f32(i32 46, float 0x3FF2205BA0000000, float %2524, float %2529), !dx.precise !20
  %2531 = call float @dx.op.tertiary.f32(i32 46, float 0xBF81198080000000, float %2525, float %2530), !dx.precise !20
  %2532 = fmul float %2523, 0xBF92961CC0000000
  %2533 = call float @dx.op.tertiary.f32(i32 46, float 0xBFB9BF89C0000000, float %2524, float %2532), !dx.precise !20
  %2534 = call float @dx.op.tertiary.f32(i32 46, float 0x3FF1E65140000000, float %2525, float %2533), !dx.precise !20
  %2535 = fmul float %1935, %2528
  %2536 = fmul float %1935, %2531
  %2537 = fmul float %1935, %2534
  br label %2538
; <label>:2538
  %2539 = phi float [ %2205, %2204 ], [ %2535, %2519 ], [ 0.000000e+00, %2097 ]
  %2540 = phi float [ %2205, %2204 ], [ %2536, %2519 ], [ 0.000000e+00, %2097 ]
  %2541 = phi float [ %2205, %2204 ], [ %2537, %2519 ], [ 0.000000e+00, %2097 ]
  %2542 = fmul float %2539, 4.800000e+01
  %2543 = fmul float %2540, 4.800000e+01
  %2544 = fmul float %2541, 4.800000e+01
  %2545 = fmul float %2542, 0x3FE39E7E60000000
  %2546 = call float @dx.op.tertiary.f32(i32 46, float 0x3FD5BABF40000000, float %2543, float %2545), !dx.precise !20
  %2547 = call float @dx.op.tertiary.f32(i32 46, float 0x3FA8421D80000000, float %2544, float %2546), !dx.precise !20
  %2548 = fmul float %2542, 0x3FB1F83740000000
  %2549 = call float @dx.op.tertiary.f32(i32 46, float 0x3FED52C560000000, float %2543, float %2548), !dx.precise !20
  %2550 = call float @dx.op.tertiary.f32(i32 46, float 0x3F8B8CF180000000, float %2544, float %2549), !dx.precise !20
  %2551 = fmul float %2542, 0x3F951C4100000000
  %2552 = call float @dx.op.tertiary.f32(i32 46, float 0x3FBC0CC3E0000000, float %2543, float %2551), !dx.precise !20
  %2553 = call float @dx.op.tertiary.f32(i32 46, float 0x3FEBD58560000000, float %2544, float %2552), !dx.precise !20
  %2554 = fcmp ogt float %57, 0.000000e+00
  br i1 %2554, label %2555, label %2756
; <label>:2555
  %2556 = fmul float %2547, 0x3FE532D320000000
  %2557 = call float @dx.op.tertiary.f32(i32 46, float 0x3FC1270CC0000000, float %2550, float %2556), !dx.precise !20
  %2558 = call float @dx.op.tertiary.f32(i32 46, float 0x3FC3FDF540000000, float %2553, float %2557), !dx.precise !20
  %2559 = fmul float %2547, 0x3FD16C3200000000
  %2560 = call float @dx.op.tertiary.f32(i32 46, float 0x3FE59213E0000000, float %2550, float %2559), !dx.precise !20
  %2561 = call float @dx.op.tertiary.f32(i32 46, float 0x3FAB7D3140000000, float %2553, float %2560), !dx.precise !20
  %2562 = fmul float %2547, 0xBF76D571A0000000
  %2563 = call float @dx.op.tertiary.f32(i32 46, float 0x3F70A1FCE0000000, float %2550, float %2562), !dx.precise !20
  %2564 = call float @dx.op.tertiary.f32(i32 46, float 0x3FF02A5960000000, float %2553, float %2563), !dx.precise !20
  %2565 = fmul float %2558, 0x3FFB776740000000
  %2566 = call float @dx.op.tertiary.f32(i32 46, float 0xBFD6C34F60000000, float %2561, float %2565), !dx.precise !20
  %2567 = call float @dx.op.tertiary.f32(i32 46, float 0xBFD0372740000000, float %2564, float %2566), !dx.precise !20
  %2568 = fmul float %2558, 0xBFE5557A60000000
  %2569 = call float @dx.op.tertiary.f32(i32 46, float 0x3FF9DD1B60000000, float %2561, float %2568), !dx.precise !20
  %2570 = call float @dx.op.tertiary.f32(i32 46, float 0x3F9025A140000000, float %2564, float %2569), !dx.precise !20
  %2571 = fmul float %2558, 0x3F92102EC0000000
  %2572 = call float @dx.op.tertiary.f32(i32 46, float 0xBFA5E607A0000000, float %2561, float %2571), !dx.precise !20
  %2573 = call float @dx.op.tertiary.f32(i32 46, float 0x3FEE25B580000000, float %2564, float %2572), !dx.precise !20
  %2574 = fmul float %2567, 0x3FDA600000000000
  %2575 = call float @dx.op.tertiary.f32(i32 46, float 0x3FE0C40000000000, float %2570, float %2574), !dx.precise !20
  %2576 = call float @dx.op.tertiary.f32(i32 46, float 0x3FB0600000000000, float %2573, float %2575), !dx.precise !20
  %2577 = fmul float %2567, 0x3FC5580000000000
  %2578 = call float @dx.op.tertiary.f32(i32 46, float 0x3FE70E0000000000, float %2570, float %2577), !dx.precise !20
  %2579 = call float @dx.op.tertiary.f32(i32 46, float 0x3FBCE00000000000, float %2573, float %2578), !dx.precise !20
  %2580 = fmul float %2567, 0x3F98C00000000000
  %2581 = call float @dx.op.tertiary.f32(i32 46, float 0x3FB3500000000000, float %2570, float %2580), !dx.precise !20
  %2582 = call float @dx.op.tertiary.f32(i32 46, float 0x3FECD00000000000, float %2573, float %2581), !dx.precise !20
  %2583 = fmul float %2576, 0x4000AAAAA0000000
  %2584 = fmul float %2579, 0x4000AAAAA0000000
  %2585 = fmul float %2582, 0x4000AAAAA0000000
  %2586 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %2583), !dx.precise !20
  %2587 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %2584), !dx.precise !20
  %2588 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %2585), !dx.precise !20
  %2589 = call float @dx.op.binary.f32(i32 35, float %2586, float 0.000000e+00), !dx.precise !20
  %2590 = call float @dx.op.binary.f32(i32 35, float %2587, float 0.000000e+00), !dx.precise !20
  %2591 = call float @dx.op.binary.f32(i32 35, float %2588, float 0.000000e+00), !dx.precise !20
  %2592 = fmul float %2589, 0x3F1A36E2E0000000
  %2593 = fmul float %2590, 0x3F1A36E2E0000000
  %2594 = fmul float %2591, 0x3F1A36E2E0000000
  %2595 = call float @dx.op.unary.f32(i32 23, float %2592), !dx.precise !20
  %2596 = call float @dx.op.unary.f32(i32 23, float %2593), !dx.precise !20
  %2597 = call float @dx.op.unary.f32(i32 23, float %2594), !dx.precise !20
  %2598 = fmul float %2595, 0x3FC4640000000000
  %2599 = fmul float %2596, 0x3FC4640000000000
  %2600 = fmul float %2597, 0x3FC4640000000000
  %2601 = call float @dx.op.unary.f32(i32 21, float %2598), !dx.precise !20
  %2602 = call float @dx.op.unary.f32(i32 21, float %2599), !dx.precise !20
  %2603 = call float @dx.op.unary.f32(i32 21, float %2600), !dx.precise !20
  %2604 = fmul float %2601, 0x4032DA0000000000
  %2605 = fmul float %2602, 0x4032DA0000000000
  %2606 = fmul float %2603, 0x4032DA0000000000
  %2607 = fadd float %2604, 8.359375e-01
  %2608 = fadd float %2605, 8.359375e-01
  %2609 = fadd float %2606, 8.359375e-01
  %2610 = fmul float %2601, 1.868750e+01
  %2611 = fmul float %2602, 1.868750e+01
  %2612 = fmul float %2603, 1.868750e+01
  %2613 = fadd float %2610, 1.000000e+00
  %2614 = fadd float %2611, 1.000000e+00
  %2615 = fadd float %2612, 1.000000e+00
  %2616 = fdiv float %2607, %2613
  %2617 = fdiv float %2608, %2614
  %2618 = fdiv float %2609, %2615
  %2619 = call float @dx.op.unary.f32(i32 23, float %2616), !dx.precise !20
  %2620 = call float @dx.op.unary.f32(i32 23, float %2617), !dx.precise !20
  %2621 = call float @dx.op.unary.f32(i32 23, float %2618), !dx.precise !20
  %2622 = fmul float %2619, 7.884375e+01
  %2623 = fmul float %2620, 7.884375e+01
  %2624 = fmul float %2621, 7.884375e+01
  %2625 = call float @dx.op.unary.f32(i32 21, float %2622), !dx.precise !20
  %2626 = call float @dx.op.unary.f32(i32 21, float %2623), !dx.precise !20
  %2627 = call float @dx.op.unary.f32(i32 21, float %2624), !dx.precise !20
  %2628 = fmul float %2625, 5.000000e-01
  %2629 = call float @dx.op.tertiary.f32(i32 46, float 5.000000e-01, float %2626, float %2628), !dx.precise !20
  %2630 = call float @dx.op.tertiary.f32(i32 46, float 0.000000e+00, float %2627, float %2629), !dx.precise !20
  %2631 = fmul float %2625, 0x3FF9D20000000000
  %2632 = call float @dx.op.tertiary.f32(i32 46, float 0xC00A968000000000, float %2626, float %2631), !dx.precise !20
  %2633 = call float @dx.op.tertiary.f32(i32 46, float 0x3FFB5B0000000000, float %2627, float %2632), !dx.precise !20
  %2634 = fmul float %2625, 0x4011834000000000
  %2635 = call float @dx.op.tertiary.f32(i32 46, float 0xC010FB8000000000, float %2626, float %2634), !dx.precise !20
  %2636 = call float @dx.op.tertiary.f32(i32 46, float 0xBFC0F80000000000, float %2627, float %2635), !dx.precise !20
  %2637 = call float @dx.op.dot3.f32(i32 55, float %2547, float %2550, float %2553, float 0x3FD16C3200000000, float 0x3FE59213E0000000, float 0x3FAB7D3140000000), !dx.precise !20
  %2638 = call float @dx.op.binary.f32(i32 35, float 0x3E45798EE0000000, float %2637), !dx.precise !20
  %2639 = fdiv float %2638, 0x4013333340000000
  %2640 = call float @dx.op.unary.f32(i32 23, float %2639), !dx.precise !20
  %2641 = fsub float %67, %66
  %2642 = fsub float %2640, %66
  %2643 = fdiv float %2642, %2641
  %2644 = call float @dx.op.unary.f32(i32 7, float %2643), !dx.precise !20
  %2645 = fmul float %2644, 2.000000e+00
  %2646 = fsub float 3.000000e+00, %2645
  %2647 = fmul float %2644, %2646
  %2648 = fmul float %2644, %2647
  %2649 = fsub float %72, %71
  %2650 = fsub float %2640, %71
  %2651 = fdiv float %2650, %2649
  %2652 = call float @dx.op.unary.f32(i32 7, float %2651), !dx.precise !20
  %2653 = fmul float %2652, 2.000000e+00
  %2654 = fsub float 3.000000e+00, %2653
  %2655 = fmul float %2652, %2654
  %2656 = fmul float %2652, %2655
  %2657 = fsub float 1.000000e+00, %2656
  %2658 = fmul float %2648, %2657
  %2659 = fmul float %75, 0x3FD32E4120000000
  %2660 = fmul float %2633, %2633
  %2661 = fmul float %2636, %2636
  %2662 = fadd float %2660, %2661
  %2663 = call float @dx.op.unary.f32(i32 24, float %2662), !dx.precise !20
  %2664 = call float @dx.op.binary.f32(i32 35, float %2630, float %2659), !dx.precise !20
  %2665 = call float @dx.op.binary.f32(i32 35, float %2664, float 0x3F1A36E2E0000000), !dx.precise !20
  %2666 = fdiv float %2663, %2665
  %2667 = fsub float %62, %61
  %2668 = fsub float %2666, %61
  %2669 = fdiv float %2668, %2667
  %2670 = call float @dx.op.unary.f32(i32 7, float %2669), !dx.precise !20
  %2671 = fmul float %2670, 2.000000e+00
  %2672 = fsub float 3.000000e+00, %2671
  %2673 = fmul float %2670, %2672
  %2674 = fmul float %2670, %2673
  %2675 = fsub float 1.000000e+00, %2674
  %2676 = fmul float %57, %2658
  %2677 = fmul float %2676, %2675
  %2678 = fadd float %2677, 1.000000e+00
  %2679 = fmul float %2633, %2678
  %2680 = fmul float %2636, %2678
  %2681 = call float @dx.op.tertiary.f32(i32 46, float 0x3F81A19D60000000, float %2679, float %2630), !dx.precise !20
  %2682 = call float @dx.op.tertiary.f32(i32 46, float 0x3FBC6C7000000000, float %2680, float %2681), !dx.precise !20
  %2683 = call float @dx.op.tertiary.f32(i32 46, float 0xBF81A19D60000000, float %2679, float %2630), !dx.precise !20
  %2684 = call float @dx.op.tertiary.f32(i32 46, float 0xBFBC6C7000000000, float %2680, float %2683), !dx.precise !20
  %2685 = call float @dx.op.tertiary.f32(i32 46, float 0x3FE1EBC6E0000000, float %2679, float %2630), !dx.precise !20
  %2686 = call float @dx.op.tertiary.f32(i32 46, float 0xBFD48527E0000000, float %2680, float %2685), !dx.precise !20
  %2687 = call float @dx.op.unary.f32(i32 7, float %2682), !dx.precise !20
  %2688 = call float @dx.op.unary.f32(i32 7, float %2684), !dx.precise !20
  %2689 = call float @dx.op.unary.f32(i32 7, float %2686), !dx.precise !20
  %2690 = call float @dx.op.unary.f32(i32 23, float %2687), !dx.precise !20
  %2691 = call float @dx.op.unary.f32(i32 23, float %2688), !dx.precise !20
  %2692 = call float @dx.op.unary.f32(i32 23, float %2689), !dx.precise !20
  %2693 = fmul float %2690, 0x3F89F9B580000000
  %2694 = fmul float %2691, 0x3F89F9B580000000
  %2695 = fmul float %2692, 0x3F89F9B580000000
  %2696 = call float @dx.op.unary.f32(i32 21, float %2693), !dx.precise !20
  %2697 = call float @dx.op.unary.f32(i32 21, float %2694), !dx.precise !20
  %2698 = call float @dx.op.unary.f32(i32 21, float %2695), !dx.precise !20
  %2699 = fadd float %2696, -8.359375e-01
  %2700 = fadd float %2697, -8.359375e-01
  %2701 = fadd float %2698, -8.359375e-01
  %2702 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %2699), !dx.precise !20
  %2703 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %2700), !dx.precise !20
  %2704 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %2701), !dx.precise !20
  %2705 = fmul float %2696, 1.868750e+01
  %2706 = fmul float %2697, 1.868750e+01
  %2707 = fmul float %2698, 1.868750e+01
  %2708 = fsub float 0x4032DA0000000000, %2705
  %2709 = fsub float 0x4032DA0000000000, %2706
  %2710 = fsub float 0x4032DA0000000000, %2707
  %2711 = fdiv float %2702, %2708
  %2712 = fdiv float %2703, %2709
  %2713 = fdiv float %2704, %2710
  %2714 = call float @dx.op.unary.f32(i32 23, float %2711), !dx.precise !20
  %2715 = call float @dx.op.unary.f32(i32 23, float %2712), !dx.precise !20
  %2716 = call float @dx.op.unary.f32(i32 23, float %2713), !dx.precise !20
  %2717 = fmul float %2714, 0x40191C0D60000000
  %2718 = fmul float %2715, 0x40191C0D60000000
  %2719 = fmul float %2716, 0x40191C0D60000000
  %2720 = call float @dx.op.unary.f32(i32 21, float %2717), !dx.precise !20
  %2721 = call float @dx.op.unary.f32(i32 21, float %2718), !dx.precise !20
  %2722 = call float @dx.op.unary.f32(i32 21, float %2719), !dx.precise !20
  %2723 = fmul float %2720, 1.000000e+04
  %2724 = fmul float %2721, 1.000000e+04
  %2725 = fmul float %2722, 1.000000e+04
  %2726 = fmul float %2723, 0x400B7E2BA0000000
  %2727 = call float @dx.op.tertiary.f32(i32 46, float 0xC0040D36C0000000, float %2724, float %2726), !dx.precise !20
  %2728 = call float @dx.op.tertiary.f32(i32 46, float 0x3FB1E163C0000000, float %2725, float %2727), !dx.precise !20
  %2729 = fmul float %2723, 0xBFE9529260000000
  %2730 = call float @dx.op.tertiary.f32(i32 46, float 0x3FFFBCD3E0000000, float %2724, float %2729), !dx.precise !20
  %2731 = call float @dx.op.tertiary.f32(i32 46, float 0xBFC89C5520000000, float %2725, float %2730), !dx.precise !20
  %2732 = fmul float %2723, 0xBF9A929C40000000
  %2733 = call float @dx.op.tertiary.f32(i32 46, float 0xBFB95268C0000000, float %2724, float %2732), !dx.precise !20
  %2734 = call float @dx.op.tertiary.f32(i32 46, float 0x3FF1FF7100000000, float %2725, float %2733), !dx.precise !20
  %2735 = fmul float %2728, 0x3FE461F5E0000000
  %2736 = call float @dx.op.tertiary.f32(i32 46, float 0x3FC282CE80000000, float %2731, float %2735), !dx.precise !20
  %2737 = call float @dx.op.tertiary.f32(i32 46, float 0x3FC59DE440000000, float %2734, float %2736), !dx.precise !20
  %2738 = fmul float %2728, 0x3FD0D01480000000
  %2739 = call float @dx.op.tertiary.f32(i32 46, float 0x3FE5B22900000000, float %2731, float %2738), !dx.precise !20
  %2740 = call float @dx.op.tertiary.f32(i32 46, float 0x3FAE5CCB60000000, float %2734, float %2739), !dx.precise !20
  %2741 = fmul float %2728, 0.000000e+00
  %2742 = call float @dx.op.tertiary.f32(i32 46, float 0x3F9CBF1680000000, float %2731, float %2741), !dx.precise !20
  %2743 = call float @dx.op.tertiary.f32(i32 46, float 0x3FF0F9CB80000000, float %2734, float %2742), !dx.precise !20
  %2744 = fmul float %2737, 0x3FFA41A1C0000000
  %2745 = call float @dx.op.tertiary.f32(i32 46, float 0xBFD4C993C0000000, float %2740, float %2744), !dx.precise !20
  %2746 = call float @dx.op.tertiary.f32(i32 46, float 0xBFCE432A20000000, float %2743, float %2745), !dx.precise !20
  %2747 = fmul float %2737, 0xBFE53CB9E0000000
  %2748 = call float @dx.op.tertiary.f32(i32 46, float 0x3FF9D86600000000, float %2740, float %2747), !dx.precise !20
  %2749 = call float @dx.op.tertiary.f32(i32 46, float 0x3F91289380000000, float %2743, float %2748), !dx.precise !20
  %2750 = fmul float %2737, 0x3F8801A600000000
  %2751 = call float @dx.op.tertiary.f32(i32 46, float 0xBF80F76F00000000, float %2740, float %2750), !dx.precise !20
  %2752 = call float @dx.op.tertiary.f32(i32 46, float 0x3FEFA0EE40000000, float %2743, float %2751), !dx.precise !20
  %2753 = fdiv float %2746, 0x4000AAAAA0000000
  %2754 = fdiv float %2749, 0x4000AAAAA0000000
  %2755 = fdiv float %2752, 0x4000AAAAA0000000
  br label %2756
; <label>:2756
  %2757 = phi float [ %2753, %2555 ], [ %2547, %2538 ]
  %2758 = phi float [ %2754, %2555 ], [ %2550, %2538 ]
  %2759 = phi float [ %2755, %2555 ], [ %2553, %2538 ]
  %2760 = fdiv float %2757, 4.800000e+01
  %2761 = fdiv float %2758, 4.800000e+01
  %2762 = fdiv float %2759, 4.800000e+01
  br label %4819
; <label>:2763
  %2764 = fmul float %26, %88
  %2765 = fmul float %29, %88
  %2766 = fmul float %32, %88
  %2767 = icmp eq i32 %79, 4
  %2768 = call float @dx.op.binary.f32(i32 36, float %2764, float %2765), !dx.precise !20
  %2769 = call float @dx.op.binary.f32(i32 36, float %2768, float %2766), !dx.precise !20
  %2770 = call float @dx.op.binary.f32(i32 35, float %2764, float %2765), !dx.precise !20
  %2771 = call float @dx.op.binary.f32(i32 35, float %2770, float %2766), !dx.precise !20
  %2772 = call float @dx.op.binary.f32(i32 35, float %2771, float 0x3DDB7CDFE0000000), !dx.precise !20
  %2773 = call float @dx.op.binary.f32(i32 35, float %2769, float 0x3DDB7CDFE0000000), !dx.precise !20
  %2774 = fsub float %2772, %2773
  %2775 = call float @dx.op.binary.f32(i32 35, float %2771, float 0x3F847AE140000000), !dx.precise !20
  %2776 = fdiv float %2774, %2775
  %2777 = fadd float %2776, 0xBFD99999A0000000
  %2778 = fdiv float %2777, 0x3FC99999A0000000
  %2779 = fmul float %2778, 5.000000e-01
  %2780 = call float @dx.op.unary.f32(i32 6, float %2779), !dx.precise !20
  %2781 = fsub float 1.000000e+00, %2780
  %2782 = call float @dx.op.binary.f32(i32 35, float %2781, float 0.000000e+00), !dx.precise !20
  %2783 = fcmp ogt float %2778, 0.000000e+00
  %2784 = fcmp olt float %2778, 0.000000e+00
  %2785 = zext i1 %2783 to i32
  %2786 = zext i1 %2784 to i32
  %2787 = sub nsw i32 %2785, %2786
  %2788 = sitofp i32 %2787 to float
  %2789 = fmul float %2782, %2782
  %2790 = fsub float 1.000000e+00, %2789
  %2791 = fmul float %2788, %2790
  %2792 = fadd float %2791, 1.000000e+00
  %2793 = fmul float %2792, 5.000000e-01
  %2794 = fmul float %2793, 0x3FA99999A0000000
  %2795 = fsub float %2766, %2765
  %2796 = fmul float %2766, %2795
  %2797 = fsub float %2765, %2764
  %2798 = fmul float %2765, %2797
  %2799 = fadd float %2796, %2798
  %2800 = fsub float %2764, %2766
  %2801 = fmul float %2764, %2800
  %2802 = fadd float %2801, %2799
  %2803 = call float @dx.op.binary.f32(i32 35, float %2802, float 0.000000e+00), !dx.precise !20
  %2804 = call float @dx.op.unary.f32(i32 24, float %2803), !dx.precise !20
  %2805 = fadd float %2766, %2765
  %2806 = fadd float %2764, %2805
  %2807 = fmul float %2804, 1.750000e+00
  %2808 = fadd float %2806, %2807
  %2809 = fdiv float %2808, 3.000000e+00
  %2810 = fcmp ugt float %2809, 0x3FAB4E81C0000000
  br i1 %2810, label %2811, label %2817
; <label>:2811
  %2812 = fcmp ult float %2809, 0x3FC47AE140000000
  br i1 %2812, label %2813, label %2817
; <label>:2813
  %2814 = fdiv float 0x3FB47AE140000000, %2809
  %2815 = fadd float %2814, -5.000000e-01
  %2816 = fmul float %2794, %2815
  br label %2817
; <label>:2817
  %2818 = phi float [ %2816, %2813 ], [ %2794, %2763 ], [ 0.000000e+00, %2811 ]
  %2819 = fmul float %54, %2818
  %2820 = fadd float %2819, 1.000000e+00
  %2821 = fmul float %2764, %2820
  %2822 = fmul float %2765, %2820
  %2823 = fmul float %2766, %2820
  %2824 = fcmp oeq float %2821, %2822
  %2825 = fcmp oeq float %2822, %2823
  %2826 = and i1 %2824, %2825
  br i1 %2826, label %2850, label %2827
; <label>:2827
  %2828 = fmul float %2821, 2.000000e+00
  %2829 = fsub float %2828, %2822
  %2830 = fsub float %2829, %2823
  %2831 = fsub float %2822, %2823
  %2832 = fmul float %2831, 0x3FFBB67AE0000000
  %2833 = fdiv float %2832, %2830
  %2834 = call float @dx.op.unary.f32(i32 17, float %2833), !dx.precise !20
  %2835 = fadd float %2834, 0x400921FB60000000
  %2836 = fadd float %2834, 0xC00921FB60000000
  %2837 = fcmp olt float %2830, 0.000000e+00
  %2838 = fcmp oeq float %2830, 0.000000e+00
  %2839 = fcmp oge float %2832, 0.000000e+00
  %2840 = fcmp olt float %2832, 0.000000e+00
  %2841 = and i1 %2839, %2837
  %2842 = select i1 %2841, float %2835, float %2834
  %2843 = and i1 %2840, %2837
  %2844 = select i1 %2843, float %2836, float %2842
  %2845 = and i1 %2840, %2838
  %2846 = and i1 %2839, %2838
  %2847 = fmul float %2844, 0x404CA5DC00000000
  %2848 = select i1 %2845, float -9.000000e+01, float %2847
  %2849 = select i1 %2846, float 9.000000e+01, float %2848
  br label %2850
; <label>:2850
  %2851 = phi float [ %2849, %2827 ], [ 0.000000e+00, %2817 ]
  %2852 = fcmp olt float %2851, 0.000000e+00
  %2853 = fadd float %2851, 3.600000e+02
  %2854 = select i1 %2852, float %2853, float %2851
  %2855 = call float @dx.op.binary.f32(i32 35, float %2854, float 0.000000e+00), !dx.precise !20
  %2856 = call float @dx.op.binary.f32(i32 36, float %2855, float 3.600000e+02), !dx.precise !20
  %2857 = fcmp olt float %2856, -1.800000e+02
  br i1 %2857, label %2858, label %2860
; <label>:2858
  %2859 = fadd float %2856, 3.600000e+02
  br label %2864
; <label>:2860
  %2861 = fcmp ogt float %2856, 1.800000e+02
  br i1 %2861, label %2862, label %2864
; <label>:2862
  %2863 = fadd float %2856, -3.600000e+02
  br label %2864
; <label>:2864
  %2865 = phi float [ %2859, %2858 ], [ %2863, %2862 ], [ %2856, %2860 ]
  %2866 = fcmp ogt float %2865, -6.750000e+01
  %2867 = fcmp olt float %2865, 6.750000e+01
  %2868 = and i1 %2866, %2867
  br i1 %2868, label %2869, label %2909
; <label>:2869
  %2870 = fadd float %2865, 6.750000e+01
  %2871 = fmul float %2870, 4.000000e+00
  %2872 = fdiv float %2871, 1.350000e+02
  %2873 = fptosi float %2872 to i32
  %2874 = sitofp i32 %2873 to float
  %2875 = fsub float %2872, %2874
  %2876 = fmul float %2875, %2875
  %2877 = fmul float %2875, %2876
  %2878 = icmp eq i32 %2873, 3
  br i1 %2878, label %2879, label %2887
; <label>:2879
  %2880 = fsub float -0.000000e+00, %2877
  %2881 = fdiv float %2880, 6.000000e+00
  %2882 = fmul float %2876, 5.000000e-01
  %2883 = fadd float %2882, %2881
  %2884 = fmul float %2875, 5.000000e-01
  %2885 = fsub float %2883, %2884
  %2886 = fadd float %2885, 0x3FC5555560000000
  br label %2906
; <label>:2887
  %2888 = icmp eq i32 %2873, 2
  br i1 %2888, label %2889, label %2893
; <label>:2889
  %2890 = fmul float %2877, 5.000000e-01
  %2891 = fsub float %2890, %2876
  %2892 = fadd float %2891, 0x3FE5555560000000
  br label %2906
; <label>:2893
  %2894 = icmp eq i32 %2873, 1
  br i1 %2894, label %2895, label %2902
; <label>:2895
  %2896 = fmul float %2877, 5.000000e-01
  %2897 = fmul float %2876, 5.000000e-01
  %2898 = fsub float %2897, %2896
  %2899 = fmul float %2875, 5.000000e-01
  %2900 = fadd float %2899, %2898
  %2901 = fadd float %2900, 0x3FC5555560000000
  br label %2906
; <label>:2902
  %2903 = icmp eq i32 %2873, 0
  %2904 = fdiv float %2877, 6.000000e+00
  %2905 = select i1 %2903, float %2904, float 0.000000e+00
  br label %2906
; <label>:2906
  %2907 = phi float [ %2886, %2879 ], [ %2892, %2889 ], [ %2901, %2895 ], [ %2905, %2902 ]
  %2908 = fmul float %2907, 1.500000e+00
  br label %2909
; <label>:2909
  %2910 = phi float [ %2908, %2906 ], [ 0.000000e+00, %2864 ]
  %2911 = fmul float %2776, %2910
  %2912 = fsub float 0x3F9EB851E0000000, %2821
  %2913 = fmul float %2912, %2911
  %2914 = fmul float %2913, 0x3FC70A3D80000000
  %2915 = fmul float %51, %2914
  %2916 = fadd float %2821, %2915
  %2917 = call float @dx.op.binary.f32(i32 35, float %2916, float 0.000000e+00), !dx.precise !20
  %2918 = call float @dx.op.binary.f32(i32 35, float %2822, float 0.000000e+00), !dx.precise !20
  %2919 = call float @dx.op.binary.f32(i32 35, float %2823, float 0.000000e+00), !dx.precise !20
  %2920 = fmul float %2917, 0x3FF7391880000000
  %2921 = call float @dx.op.tertiary.f32(i32 46, float 0xBFCE45FC00000000, float %2918, float %2920), !dx.precise !20
  %2922 = call float @dx.op.tertiary.f32(i32 46, float 0xBFCB82C780000000, float %2919, float %2921), !dx.precise !20
  %2923 = fmul float %2917, 0xBFB3990600000000
  %2924 = call float @dx.op.tertiary.f32(i32 46, float 0x3FF2D1D640000000, float %2918, float %2923), !dx.precise !20
  %2925 = call float @dx.op.tertiary.f32(i32 46, float 0xBFB9845C60000000, float %2919, float %2924), !dx.precise !20
  %2926 = fmul float %2917, 0x3F81080E80000000
  %2927 = call float @dx.op.tertiary.f32(i32 46, float 0xBF78B57B80000000, float %2918, float %2926), !dx.precise !20
  %2928 = call float @dx.op.tertiary.f32(i32 46, float 0x3FEFED4AC0000000, float %2919, float %2927), !dx.precise !20
  %2929 = call float @dx.op.binary.f32(i32 35, float %2922, float 0.000000e+00), !dx.precise !20
  %2930 = call float @dx.op.binary.f32(i32 35, float %2925, float 0.000000e+00), !dx.precise !20
  %2931 = call float @dx.op.binary.f32(i32 35, float %2928, float 0.000000e+00), !dx.precise !20
  %2932 = call float @dx.op.binary.f32(i32 36, float %2929, float 6.550400e+04), !dx.precise !20
  %2933 = call float @dx.op.binary.f32(i32 36, float %2930, float 6.550400e+04), !dx.precise !20
  %2934 = call float @dx.op.binary.f32(i32 36, float %2931, float 6.550400e+04), !dx.precise !20
  %2935 = fmul float %2932, 0x3FEF1185C0000000
  %2936 = call float @dx.op.tertiary.f32(i32 46, float 0x3F9B9C4460000000, float %2933, float %2935), !dx.precise !20
  %2937 = call float @dx.op.tertiary.f32(i32 46, float 0x3F6197CD40000000, float %2934, float %2936), !dx.precise !20
  %2938 = fmul float %2932, 0x3F864D13A0000000
  %2939 = call float @dx.op.tertiary.f32(i32 46, float 0x3FEF953360000000, float %2933, float %2938), !dx.precise !20
  %2940 = call float @dx.op.tertiary.f32(i32 46, float 0x3F6197CD40000000, float %2934, float %2939), !dx.precise !20
  %2941 = call float @dx.op.tertiary.f32(i32 46, float 0x3F9B9C4460000000, float %2933, float %2938), !dx.precise !20
  %2942 = call float @dx.op.tertiary.f32(i32 46, float 0x3FEEC9EAA0000000, float %2934, float %2941), !dx.precise !20
  br i1 %2767, label %2943, label %3100
; <label>:2943
  %2944 = fcmp ogt float %2937, 0.000000e+00
  %2945 = select i1 %2944, float %2937, float 0x3F10000000000000
  %2946 = call float @dx.op.unary.f32(i32 23, float %2945), !dx.precise !20
  %2947 = fmul float %2946, 0x3FD3441360000000
  %2948 = fcmp ugt float %2947, 0xC0150A6C00000000
  br i1 %2948, label %2949, label %2992
; <label>:2949
  %2950 = fcmp olt float %2947, 0x4012B1FBE0000000
  br i1 %2950, label %2951, label %2992
; <label>:2951
  %2952 = fcmp olt float %2947, 0xBFE7D4CEC0000000
  br i1 %2952, label %2953, label %2957
; <label>:2953
  %2954 = fadd float %2947, 0x40150A6C00000000
  %2955 = fmul float %2954, 3.000000e+00
  %2956 = fdiv float %2955, 0x40120FD220000000
  br label %2961
; <label>:2957
  %2958 = fadd float %2947, 0x3FE7D4CEC0000000
  %2959 = fmul float %2958, 3.000000e+00
  %2960 = fdiv float %2959, 0x4015AC95C0000000
  br label %2961
; <label>:2961
  %2962 = phi float [ %2956, %2953 ], [ %2960, %2957 ]
  %2963 = fptosi float %2962 to i32
  %2964 = sitofp i32 %2963 to float
  %2965 = fsub float %2962, %2964
  %2966 = icmp eq i32 %2963, 0
  br i1 %2952, label %2967, label %2973
; <label>:2967
  br i1 %2966, label %2978, label %2968
; <label>:2968
  %2969 = icmp eq i32 %2963, 1
  %2970 = select i1 %2969, float -4.000000e+00, float 0xC009424EA0000000
  %2971 = select i1 %2969, float 0xC009424EA0000000, float 0xBFDF0E5600000000
  %2972 = select i1 %2969, float 0xBFDF0E5600000000, float 0x3FFD904FE0000000
  br label %2978
; <label>:2973
  br i1 %2966, label %2978, label %2974
; <label>:2974
  %2975 = icmp eq i32 %2963, 1
  %2976 = select i1 %2975, float 0x4000A5F360000000, float 0x400D585180000000
  %2977 = select i1 %2975, float 0x400D585180000000, float 4.000000e+00
  br label %2978
; <label>:2978
  %2979 = phi float [ -4.000000e+00, %2967 ], [ 0xBFE6FE58E0000000, %2973 ], [ %2970, %2968 ], [ %2976, %2974 ]
  %2980 = phi float [ -4.000000e+00, %2967 ], [ 0x4000A5F360000000, %2973 ], [ %2971, %2968 ], [ %2977, %2974 ]
  %2981 = phi float [ 0xC009424EA0000000, %2967 ], [ 0x400D585180000000, %2973 ], [ %2972, %2968 ], [ 4.000000e+00, %2974 ]
  %2982 = fmul float %2979, 5.000000e-01
  %2983 = call float @dx.op.tertiary.f32(i32 46, float -1.000000e+00, float %2980, float %2982), !dx.precise !20
  %2984 = call float @dx.op.tertiary.f32(i32 46, float 5.000000e-01, float %2981, float %2983), !dx.precise !20
  %2985 = fsub float -0.000000e+00, %2979
  %2986 = call float @dx.op.tertiary.f32(i32 46, float 1.000000e+00, float %2980, float %2985), !dx.precise !20
  %2987 = call float @dx.op.tertiary.f32(i32 46, float 0.000000e+00, float %2981, float %2986), !dx.precise !20
  %2988 = call float @dx.op.tertiary.f32(i32 46, float 5.000000e-01, float %2980, float %2982), !dx.precise !20
  %2989 = call float @dx.op.tertiary.f32(i32 46, float 0.000000e+00, float %2981, float %2988), !dx.precise !20
  %2990 = fmul float %2965, %2965
  %2991 = call float @dx.op.dot3.f32(i32 55, float %2990, float %2965, float 1.000000e+00, float %2984, float %2987, float %2989), !dx.precise !20
  br label %2992
; <label>:2992
  %2993 = phi float [ %2991, %2978 ], [ -4.000000e+00, %2943 ], [ 4.000000e+00, %2949 ]
  %2994 = fmul float %2993, 0x400A934F00000000
  %2995 = call float @dx.op.unary.f32(i32 21, float %2994), !dx.precise !20
  %2996 = fcmp ogt float %2940, 0.000000e+00
  %2997 = select i1 %2996, float %2940, float 0x3F10000000000000
  %2998 = call float @dx.op.unary.f32(i32 23, float %2997), !dx.precise !20
  %2999 = fmul float %2998, 0x3FD3441360000000
  %3000 = fcmp ugt float %2999, 0xC0150A6C00000000
  br i1 %3000, label %3001, label %3044
; <label>:3001
  %3002 = fcmp olt float %2999, 0x4012B1FBE0000000
  br i1 %3002, label %3003, label %3044
; <label>:3003
  %3004 = fcmp olt float %2999, 0xBFE7D4CEC0000000
  br i1 %3004, label %3005, label %3009
; <label>:3005
  %3006 = fadd float %2999, 0x40150A6C00000000
  %3007 = fmul float %3006, 3.000000e+00
  %3008 = fdiv float %3007, 0x40120FD220000000
  br label %3013
; <label>:3009
  %3010 = fadd float %2999, 0x3FE7D4CEC0000000
  %3011 = fmul float %3010, 3.000000e+00
  %3012 = fdiv float %3011, 0x4015AC95C0000000
  br label %3013
; <label>:3013
  %3014 = phi float [ %3008, %3005 ], [ %3012, %3009 ]
  %3015 = fptosi float %3014 to i32
  %3016 = sitofp i32 %3015 to float
  %3017 = fsub float %3014, %3016
  %3018 = icmp eq i32 %3015, 0
  br i1 %3004, label %3019, label %3025
; <label>:3019
  br i1 %3018, label %3030, label %3020
; <label>:3020
  %3021 = icmp eq i32 %3015, 1
  %3022 = select i1 %3021, float -4.000000e+00, float 0xC009424EA0000000
  %3023 = select i1 %3021, float 0xC009424EA0000000, float 0xBFDF0E5600000000
  %3024 = select i1 %3021, float 0xBFDF0E5600000000, float 0x3FFD904FE0000000
  br label %3030
; <label>:3025
  br i1 %3018, label %3030, label %3026
; <label>:3026
  %3027 = icmp eq i32 %3015, 1
  %3028 = select i1 %3027, float 0x4000A5F360000000, float 0x400D585180000000
  %3029 = select i1 %3027, float 0x400D585180000000, float 4.000000e+00
  br label %3030
; <label>:3030
  %3031 = phi float [ -4.000000e+00, %3019 ], [ 0xBFE6FE58E0000000, %3025 ], [ %3022, %3020 ], [ %3028, %3026 ]
  %3032 = phi float [ -4.000000e+00, %3019 ], [ 0x4000A5F360000000, %3025 ], [ %3023, %3020 ], [ %3029, %3026 ]
  %3033 = phi float [ 0xC009424EA0000000, %3019 ], [ 0x400D585180000000, %3025 ], [ %3024, %3020 ], [ 4.000000e+00, %3026 ]
  %3034 = fmul float %3031, 5.000000e-01
  %3035 = call float @dx.op.tertiary.f32(i32 46, float -1.000000e+00, float %3032, float %3034), !dx.precise !20
  %3036 = call float @dx.op.tertiary.f32(i32 46, float 5.000000e-01, float %3033, float %3035), !dx.precise !20
  %3037 = fsub float -0.000000e+00, %3031
  %3038 = call float @dx.op.tertiary.f32(i32 46, float 1.000000e+00, float %3032, float %3037), !dx.precise !20
  %3039 = call float @dx.op.tertiary.f32(i32 46, float 0.000000e+00, float %3033, float %3038), !dx.precise !20
  %3040 = call float @dx.op.tertiary.f32(i32 46, float 5.000000e-01, float %3032, float %3034), !dx.precise !20
  %3041 = call float @dx.op.tertiary.f32(i32 46, float 0.000000e+00, float %3033, float %3040), !dx.precise !20
  %3042 = fmul float %3017, %3017
  %3043 = call float @dx.op.dot3.f32(i32 55, float %3042, float %3017, float 1.000000e+00, float %3036, float %3039, float %3041), !dx.precise !20
  br label %3044
; <label>:3044
  %3045 = phi float [ %3043, %3030 ], [ -4.000000e+00, %2992 ], [ 4.000000e+00, %3001 ]
  %3046 = fmul float %3045, 0x400A934F00000000
  %3047 = call float @dx.op.unary.f32(i32 21, float %3046), !dx.precise !20
  %3048 = fcmp ogt float %2942, 0.000000e+00
  %3049 = select i1 %3048, float %2942, float 0x3F10000000000000
  %3050 = call float @dx.op.unary.f32(i32 23, float %3049), !dx.precise !20
  %3051 = fmul float %3050, 0x3FD3441360000000
  %3052 = fcmp ugt float %3051, 0xC0150A6C00000000
  br i1 %3052, label %3053, label %3096
; <label>:3053
  %3054 = fcmp olt float %3051, 0x4012B1FBE0000000
  br i1 %3054, label %3055, label %3096
; <label>:3055
  %3056 = fcmp olt float %3051, 0xBFE7D4CEC0000000
  br i1 %3056, label %3057, label %3061
; <label>:3057
  %3058 = fadd float %3051, 0x40150A6C00000000
  %3059 = fmul float %3058, 3.000000e+00
  %3060 = fdiv float %3059, 0x40120FD220000000
  br label %3065
; <label>:3061
  %3062 = fadd float %3051, 0x3FE7D4CEC0000000
  %3063 = fmul float %3062, 3.000000e+00
  %3064 = fdiv float %3063, 0x4015AC95C0000000
  br label %3065
; <label>:3065
  %3066 = phi float [ %3060, %3057 ], [ %3064, %3061 ]
  %3067 = fptosi float %3066 to i32
  %3068 = sitofp i32 %3067 to float
  %3069 = fsub float %3066, %3068
  %3070 = icmp eq i32 %3067, 0
  br i1 %3056, label %3071, label %3077
; <label>:3071
  br i1 %3070, label %3082, label %3072
; <label>:3072
  %3073 = icmp eq i32 %3067, 1
  %3074 = select i1 %3073, float -4.000000e+00, float 0xC009424EA0000000
  %3075 = select i1 %3073, float 0xC009424EA0000000, float 0xBFDF0E5600000000
  %3076 = select i1 %3073, float 0xBFDF0E5600000000, float 0x3FFD904FE0000000
  br label %3082
; <label>:3077
  br i1 %3070, label %3082, label %3078
; <label>:3078
  %3079 = icmp eq i32 %3067, 1
  %3080 = select i1 %3079, float 0x4000A5F360000000, float 0x400D585180000000
  %3081 = select i1 %3079, float 0x400D585180000000, float 4.000000e+00
  br label %3082
; <label>:3082
  %3083 = phi float [ -4.000000e+00, %3071 ], [ 0xBFE6FE58E0000000, %3077 ], [ %3074, %3072 ], [ %3080, %3078 ]
  %3084 = phi float [ -4.000000e+00, %3071 ], [ 0x4000A5F360000000, %3077 ], [ %3075, %3072 ], [ %3081, %3078 ]
  %3085 = phi float [ 0xC009424EA0000000, %3071 ], [ 0x400D585180000000, %3077 ], [ %3076, %3072 ], [ 4.000000e+00, %3078 ]
  %3086 = fmul float %3083, 5.000000e-01
  %3087 = call float @dx.op.tertiary.f32(i32 46, float -1.000000e+00, float %3084, float %3086), !dx.precise !20
  %3088 = call float @dx.op.tertiary.f32(i32 46, float 5.000000e-01, float %3085, float %3087), !dx.precise !20
  %3089 = fsub float -0.000000e+00, %3083
  %3090 = call float @dx.op.tertiary.f32(i32 46, float 1.000000e+00, float %3084, float %3089), !dx.precise !20
  %3091 = call float @dx.op.tertiary.f32(i32 46, float 0.000000e+00, float %3085, float %3090), !dx.precise !20
  %3092 = call float @dx.op.tertiary.f32(i32 46, float 5.000000e-01, float %3084, float %3086), !dx.precise !20
  %3093 = call float @dx.op.tertiary.f32(i32 46, float 0.000000e+00, float %3085, float %3092), !dx.precise !20
  %3094 = fmul float %3069, %3069
  %3095 = call float @dx.op.dot3.f32(i32 55, float %3094, float %3069, float 1.000000e+00, float %3088, float %3091, float %3093), !dx.precise !20
  br label %3096
; <label>:3096
  %3097 = phi float [ %3095, %3082 ], [ -4.000000e+00, %3044 ], [ 4.000000e+00, %3053 ]
  %3098 = fmul float %3097, 0x400A934F00000000
  %3099 = call float @dx.op.unary.f32(i32 21, float %3098), !dx.precise !20
  br label %3100
; <label>:3100
  %3101 = phi float [ %2995, %3096 ], [ %2937, %2909 ]
  %3102 = phi float [ %3047, %3096 ], [ %2940, %2909 ]
  %3103 = phi float [ %3099, %3096 ], [ %2942, %2909 ]
  br i1 %2767, label %4206, label %3104
; <label>:3104
  %3105 = fdiv float 1.000000e+00, %39
  %3106 = fdiv float 0x3F1A36E2E0000000, %82
  %3107 = call float @dx.op.unary.f32(i32 23, float %3106), !dx.precise !20
  %3108 = fmul float %3105, %3107
  %3109 = call float @dx.op.unary.f32(i32 21, float %3108), !dx.precise !20
  %3110 = fmul float %3109, 4.800000e+01
  %3111 = fsub float 0x3F9CD03140000000, %3110
  %3112 = fdiv float 0x3FA8DEF2E0000000, %3111
  %3113 = fdiv float %85, %82
  %3114 = call float @dx.op.unary.f32(i32 23, float %3113), !dx.precise !20
  %3115 = fmul float %3105, %3114
  %3116 = call float @dx.op.unary.f32(i32 21, float %3115), !dx.precise !20
  %3117 = fmul float %3116, 4.800000e+01
  %3118 = fdiv float %3117, 4.800000e+01
  %3119 = call float @dx.op.unary.f32(i32 23, float %3118), !dx.precise !20
  %3120 = fmul float %3119, 0x3FD3441360000000
  %3121 = fmul float %3120, 1.150000e+01
  %3122 = fdiv float %3121, 0x40028CD160000000
  %3123 = fadd float %3122, 6.500000e+00
  %3124 = fmul float %3118, 0x4047FD70A0000000
  %3125 = fadd float %3124, 0x3F947AE140000000
  %3126 = fdiv float %3125, 0x4013333340000000
  %3127 = call float @dx.op.unary.f32(i32 23, float %3126), !dx.precise !20
  %3128 = fmul float %3127, 0x3FD3441360000000
  %3129 = call float @dx.op.unary.f32(i32 21, float %3123), !dx.precise !20
  %3130 = fmul float %3129, 0x3FC70A3D80000000
  %3131 = fcmp ogt float %3130, 0.000000e+00
  %3132 = select i1 %3131, float %3130, float 0x3F10000000000000
  %3133 = call float @dx.op.unary.f32(i32 23, float %3132), !dx.precise !20
  %3134 = fmul float %3133, 0x3FD3441360000000
  %3135 = fcmp ugt float %3134, 0xC0150A6C00000000
  br i1 %3135, label %3136, label %3179
; <label>:3136
  %3137 = fcmp olt float %3134, 0x4012B1FBE0000000
  br i1 %3137, label %3138, label %3179
; <label>:3138
  %3139 = fcmp olt float %3134, 0xBFE7D4CEC0000000
  br i1 %3139, label %3140, label %3144
; <label>:3140
  %3141 = fadd float %3134, 0x40150A6C00000000
  %3142 = fmul float %3141, 3.000000e+00
  %3143 = fdiv float %3142, 0x40120FD220000000
  br label %3148
; <label>:3144
  %3145 = fadd float %3134, 0x3FE7D4CEC0000000
  %3146 = fmul float %3145, 3.000000e+00
  %3147 = fdiv float %3146, 0x4015AC95C0000000
  br label %3148
; <label>:3148
  %3149 = phi float [ %3143, %3140 ], [ %3147, %3144 ]
  %3150 = fptosi float %3149 to i32
  %3151 = sitofp i32 %3150 to float
  %3152 = fsub float %3149, %3151
  %3153 = icmp eq i32 %3150, 0
  br i1 %3139, label %3154, label %3160
; <label>:3154
  br i1 %3153, label %3165, label %3155
; <label>:3155
  %3156 = icmp eq i32 %3150, 1
  %3157 = select i1 %3156, float -4.000000e+00, float 0xC009424EA0000000
  %3158 = select i1 %3156, float 0xC009424EA0000000, float 0xBFDF0E5600000000
  %3159 = select i1 %3156, float 0xBFDF0E5600000000, float 0x3FFD904FE0000000
  br label %3165
; <label>:3160
  br i1 %3153, label %3165, label %3161
; <label>:3161
  %3162 = icmp eq i32 %3150, 1
  %3163 = select i1 %3162, float 0x4000A5F360000000, float 0x400D585180000000
  %3164 = select i1 %3162, float 0x400D585180000000, float 4.000000e+00
  br label %3165
; <label>:3165
  %3166 = phi float [ -4.000000e+00, %3154 ], [ 0xBFE6FE58E0000000, %3160 ], [ %3157, %3155 ], [ %3163, %3161 ]
  %3167 = phi float [ -4.000000e+00, %3154 ], [ 0x4000A5F360000000, %3160 ], [ %3158, %3155 ], [ %3164, %3161 ]
  %3168 = phi float [ 0xC009424EA0000000, %3154 ], [ 0x400D585180000000, %3160 ], [ %3159, %3155 ], [ 4.000000e+00, %3161 ]
  %3169 = fmul float %3166, 5.000000e-01
  %3170 = call float @dx.op.tertiary.f32(i32 46, float -1.000000e+00, float %3167, float %3169), !dx.precise !20
  %3171 = call float @dx.op.tertiary.f32(i32 46, float 5.000000e-01, float %3168, float %3170), !dx.precise !20
  %3172 = fsub float -0.000000e+00, %3166
  %3173 = call float @dx.op.tertiary.f32(i32 46, float 1.000000e+00, float %3167, float %3172), !dx.precise !20
  %3174 = call float @dx.op.tertiary.f32(i32 46, float 0.000000e+00, float %3168, float %3173), !dx.precise !20
  %3175 = call float @dx.op.tertiary.f32(i32 46, float 5.000000e-01, float %3167, float %3169), !dx.precise !20
  %3176 = call float @dx.op.tertiary.f32(i32 46, float 0.000000e+00, float %3168, float %3175), !dx.precise !20
  %3177 = fmul float %3152, %3152
  %3178 = call float @dx.op.dot3.f32(i32 55, float %3177, float %3152, float 1.000000e+00, float %3171, float %3174, float %3176), !dx.precise !20
  br label %3179
; <label>:3179
  %3180 = phi float [ %3178, %3165 ], [ -4.000000e+00, %3104 ], [ 4.000000e+00, %3136 ]
  %3181 = fmul float %3180, 0x400A934F00000000
  %3182 = call float @dx.op.unary.f32(i32 21, float %3181), !dx.precise !20
  %3183 = fdiv float %3182, 0x4013333340000000
  %3184 = call float @dx.op.unary.f32(i32 23, float %3183), !dx.precise !20
  %3185 = fmul float %3184, 0x3FD3441360000000
  %3186 = call float @dx.op.binary.f32(i32 36, float %3123, float 0x40204906E0000000), !dx.precise !20
  %3187 = call float @dx.op.unary.f32(i32 21, float %3186), !dx.precise !20
  %3188 = fmul float %3187, 0x3FC70A3D80000000
  %3189 = fcmp ogt float %3188, 0.000000e+00
  %3190 = select i1 %3189, float %3188, float 0x3F10000000000000
  %3191 = call float @dx.op.unary.f32(i32 23, float %3190), !dx.precise !20
  %3192 = fmul float %3191, 0x3FD3441360000000
  %3193 = fcmp ugt float %3192, 0xC0150A6C00000000
  br i1 %3193, label %3194, label %3237
; <label>:3194
  %3195 = fcmp olt float %3192, 0x4012B1FBE0000000
  br i1 %3195, label %3196, label %3237
; <label>:3196
  %3197 = fcmp olt float %3192, 0xBFE7D4CEC0000000
  br i1 %3197, label %3198, label %3202
; <label>:3198
  %3199 = fadd float %3192, 0x40150A6C00000000
  %3200 = fmul float %3199, 3.000000e+00
  %3201 = fdiv float %3200, 0x40120FD220000000
  br label %3206
; <label>:3202
  %3203 = fadd float %3192, 0x3FE7D4CEC0000000
  %3204 = fmul float %3203, 3.000000e+00
  %3205 = fdiv float %3204, 0x4015AC95C0000000
  br label %3206
; <label>:3206
  %3207 = phi float [ %3201, %3198 ], [ %3205, %3202 ]
  %3208 = fptosi float %3207 to i32
  %3209 = sitofp i32 %3208 to float
  %3210 = fsub float %3207, %3209
  %3211 = icmp eq i32 %3208, 0
  br i1 %3197, label %3212, label %3218
; <label>:3212
  br i1 %3211, label %3223, label %3213
; <label>:3213
  %3214 = icmp eq i32 %3208, 1
  %3215 = select i1 %3214, float -4.000000e+00, float 0xC009424EA0000000
  %3216 = select i1 %3214, float 0xC009424EA0000000, float 0xBFDF0E5600000000
  %3217 = select i1 %3214, float 0xBFDF0E5600000000, float 0x3FFD904FE0000000
  br label %3223
; <label>:3218
  br i1 %3211, label %3223, label %3219
; <label>:3219
  %3220 = icmp eq i32 %3208, 1
  %3221 = select i1 %3220, float 0x4000A5F360000000, float 0x400D585180000000
  %3222 = select i1 %3220, float 0x400D585180000000, float 4.000000e+00
  br label %3223
; <label>:3223
  %3224 = phi float [ -4.000000e+00, %3212 ], [ 0xBFE6FE58E0000000, %3218 ], [ %3215, %3213 ], [ %3221, %3219 ]
  %3225 = phi float [ -4.000000e+00, %3212 ], [ 0x4000A5F360000000, %3218 ], [ %3216, %3213 ], [ %3222, %3219 ]
  %3226 = phi float [ 0xC009424EA0000000, %3212 ], [ 0x400D585180000000, %3218 ], [ %3217, %3213 ], [ 4.000000e+00, %3219 ]
  %3227 = fmul float %3224, 5.000000e-01
  %3228 = call float @dx.op.tertiary.f32(i32 46, float -1.000000e+00, float %3225, float %3227), !dx.precise !20
  %3229 = call float @dx.op.tertiary.f32(i32 46, float 5.000000e-01, float %3226, float %3228), !dx.precise !20
  %3230 = fsub float -0.000000e+00, %3224
  %3231 = call float @dx.op.tertiary.f32(i32 46, float 1.000000e+00, float %3225, float %3230), !dx.precise !20
  %3232 = call float @dx.op.tertiary.f32(i32 46, float 0.000000e+00, float %3226, float %3231), !dx.precise !20
  %3233 = call float @dx.op.tertiary.f32(i32 46, float 5.000000e-01, float %3225, float %3227), !dx.precise !20
  %3234 = call float @dx.op.tertiary.f32(i32 46, float 0.000000e+00, float %3226, float %3233), !dx.precise !20
  %3235 = fmul float %3210, %3210
  %3236 = call float @dx.op.dot3.f32(i32 55, float %3235, float %3210, float 1.000000e+00, float %3229, float %3232, float %3234), !dx.precise !20
  br label %3237
; <label>:3237
  %3238 = phi float [ %3236, %3223 ], [ -4.000000e+00, %3179 ], [ 4.000000e+00, %3194 ]
  %3239 = fmul float %3238, 0x400A934F00000000
  %3240 = call float @dx.op.unary.f32(i32 21, float %3239), !dx.precise !20
  %3241 = fdiv float %3240, 0x4013333340000000
  %3242 = call float @dx.op.unary.f32(i32 23, float %3241), !dx.precise !20
  %3243 = fmul float %3242, 0x3FD3441360000000
  %3244 = fcmp olt float %3243, %3185
  br i1 %3244, label %3245, label %3296
; <label>:3245
  %3246 = fdiv float %3185, %3128
  %3247 = fadd float %3246, 0xBFF13B13C0000000
  %3248 = fdiv float %3247, 0x3FF3E8B440000000
  %3249 = call float @dx.op.binary.f32(i32 36, float %3248, float 1.000000e+00), !dx.precise !20
  %3250 = fmul float %3249, 0x3FB6C0CEE0000000
  %3251 = fsub float 0xBFB3B13B20000000, %3250
  %3252 = fmul float %3249, 0x3FB6C0CCE0000000
  %3253 = fadd float %3252, 0x3FB3B13B20000000
  %3254 = fmul float %3249, 0x3FCCA52240000000
  %3255 = fadd float %3254, 0x3FCD89D8C0000000
  %3256 = fmul float %3249, 0x3FD41E3380000000
  %3257 = fadd float %3256, 0x3FD89D8A00000000
  %3258 = fmul float %3249, 0x3FD3332780000000
  %3259 = fadd float %3258, 0x3FE13B13C0000000
  %3260 = fmul float %3249, 0x3FCCCB3180000000
  %3261 = fadd float %3260, 0x3FE62762A0000000
  %3262 = fmul float %3249, 0x3FBE8AC400000000
  %3263 = fadd float %3262, 0x3FEB13B140000000
  %3264 = fmul float %3243, 7.000000e+00
  %3265 = fdiv float %3264, %3185
  %3266 = fptosi float %3265 to i32
  %3267 = icmp eq i32 %3266, 0
  br i1 %3267, label %3280, label %3268
; <label>:3268
  %3269 = icmp eq i32 %3266, 1
  br i1 %3269, label %3280, label %3270
; <label>:3270
  %3271 = icmp eq i32 %3266, 2
  br i1 %3271, label %3280, label %3272
; <label>:3272
  %3273 = icmp eq i32 %3266, 3
  br i1 %3273, label %3280, label %3274
; <label>:3274
  %3275 = icmp eq i32 %3266, 4
  br i1 %3275, label %3280, label %3276
; <label>:3276
  %3277 = icmp eq i32 %3266, 5
  %3278 = select i1 %3277, float %3261, float %3263
  %3279 = select i1 %3277, float %3263, float 1.000000e+00
  br label %3280
; <label>:3280
  %3281 = phi float [ %3251, %3245 ], [ %3253, %3268 ], [ %3255, %3270 ], [ %3257, %3272 ], [ %3259, %3274 ], [ %3278, %3276 ]
  %3282 = phi float [ %3253, %3245 ], [ %3255, %3268 ], [ %3257, %3270 ], [ %3259, %3272 ], [ %3261, %3274 ], [ %3279, %3276 ]
  %3283 = phi float [ %3255, %3245 ], [ %3257, %3268 ], [ %3259, %3270 ], [ %3261, %3272 ], [ %3263, %3274 ], [ 1.000000e+00, %3276 ]
  %3284 = fmul float %3281, 5.000000e-01
  %3285 = call float @dx.op.tertiary.f32(i32 46, float -1.000000e+00, float %3282, float %3284), !dx.precise !20
  %3286 = call float @dx.op.tertiary.f32(i32 46, float 5.000000e-01, float %3283, float %3285), !dx.precise !20
  %3287 = fsub float -0.000000e+00, %3281
  %3288 = call float @dx.op.tertiary.f32(i32 46, float 1.000000e+00, float %3282, float %3287), !dx.precise !20
  %3289 = call float @dx.op.tertiary.f32(i32 46, float 0.000000e+00, float %3283, float %3288), !dx.precise !20
  %3290 = fmul float %3286, 2.000000e+00
  %3291 = sitofp i32 %3266 to float
  %3292 = fsub float %3265, %3291
  %3293 = fmul float %3292, %3290
  %3294 = fadd float %3293, %3289
  %3295 = fmul float %3265, %3294
  br label %3296
; <label>:3296
  %3297 = phi float [ %3295, %3280 ], [ 0.000000e+00, %3237 ]
  %3298 = fdiv float %3243, %3128
  %3299 = fmul float %3297, 5.000000e-01
  %3300 = fsub float 7.000000e+00, %3299
  %3301 = fdiv float %3300, 6.500000e+00
  %3302 = call float @dx.op.binary.f32(i32 35, float %3301, float %3297), !dx.precise !20
  %3303 = fsub float %3298, %3302
  %3304 = fsub float 0x400291E400000000, %3302
  %3305 = fdiv float %3303, %3304
  %3306 = call float @dx.op.binary.f32(i32 36, float %3305, float 1.000000e+00), !dx.precise !20
  %3307 = fmul float %3302, -5.000000e-01
  %3308 = fdiv float %3307, 7.000000e+00
  %3309 = fsub float 0xBFC5390500000000, %3308
  %3310 = fmul float %3306, %3309
  %3311 = fadd float %3308, %3310
  %3312 = fmul float %3302, 5.000000e-01
  %3313 = fdiv float %3312, 7.000000e+00
  %3314 = fsub float 0x3FC5390400000000, %3313
  %3315 = fmul float %3306, %3314
  %3316 = fadd float %3313, %3315
  %3317 = fmul float %3302, 1.500000e+00
  %3318 = fdiv float %3317, 7.000000e+00
  %3319 = fsub float 0x3FDD177D80000000, %3318
  %3320 = fmul float %3306, %3319
  %3321 = fadd float %3318, %3320
  %3322 = fmul float %3302, 2.500000e+00
  %3323 = fdiv float %3322, 7.000000e+00
  %3324 = fsub float 0x3FE65DDEC0000000, %3323
  %3325 = fmul float %3306, %3324
  %3326 = fadd float %3323, %3325
  %3327 = fmul float %3302, 3.500000e+00
  %3328 = fdiv float %3327, 7.000000e+00
  %3329 = fsub float 0x3FEAD4A780000000, %3328
  %3330 = fmul float %3306, %3329
  %3331 = fadd float %3328, %3330
  %3332 = fmul float %3302, 4.500000e+00
  %3333 = fdiv float %3332, 7.000000e+00
  %3334 = fsub float 0x3FED5A2F00000000, %3333
  %3335 = fmul float %3306, %3334
  %3336 = fadd float %3333, %3335
  %3337 = fmul float %3302, 5.500000e+00
  %3338 = fdiv float %3337, 7.000000e+00
  %3339 = fsub float 0x3FEEE509C0000000, %3338
  %3340 = fmul float %3306, %3339
  %3341 = fadd float %3338, %3340
  %3342 = fdiv float %3299, 7.000000e+00
  %3343 = fsub float 1.000000e+00, %3342
  %3344 = fadd float %3342, 1.000000e+00
  %3345 = fmul float %3128, %3311
  %3346 = fadd float %3345, 0x3FE5CCBA80000000
  %3347 = fmul float %3128, %3316
  %3348 = fadd float %3347, 0x3FE5CCBA80000000
  %3349 = fmul float %3128, %3321
  %3350 = fadd float %3349, 0x3FE5CCBA80000000
  %3351 = fmul float %3128, %3326
  %3352 = fadd float %3351, 0x3FE5CCBA80000000
  %3353 = fmul float %3128, %3331
  %3354 = fadd float %3353, 0x3FE5CCBA80000000
  %3355 = fmul float %3128, %3336
  %3356 = fadd float %3355, 0x3FE5CCBA80000000
  %3357 = fmul float %3128, %3341
  %3358 = fadd float %3357, 0x3FE5CCBA80000000
  %3359 = fmul float %3128, %3343
  %3360 = fadd float %3359, 0x3FE5CCBA80000000
  %3361 = fmul float %3128, %3344
  %3362 = fadd float %3361, 0x3FE5CCBA80000000
  %3363 = fadd float %3243, 0x3FE5CCBA80000000
  %3364 = fcmp olt float %3101, 0x3F804AAF80000000
  br i1 %3364, label %3365, label %3372
; <label>:3365
  %3366 = fdiv float %3101, 0x3F804AAF80000000
  %3367 = call float @dx.op.unary.f32(i32 23, float %3366), !dx.precise !20
  %3368 = fmul float %3112, %3367
  %3369 = call float @dx.op.unary.f32(i32 21, float %3368), !dx.precise !20
  %3370 = fmul float %3111, %3369
  %3371 = fadd float %3110, %3370
  br label %3503
; <label>:3372
  %3373 = fcmp ogt float %3101, 0.000000e+00
  %3374 = select i1 %3373, float %3101, float 0x3F10000000000000
  %3375 = call float @dx.op.unary.f32(i32 23, float %3374), !dx.precise !20
  %3376 = fmul float %3375, 0x3FD3441360000000
  %3377 = fcmp ugt float %3376, 0xC0150A6C00000000
  br i1 %3377, label %3378, label %3421
; <label>:3378
  %3379 = fcmp olt float %3376, 0x4012B1FBE0000000
  br i1 %3379, label %3380, label %3421
; <label>:3380
  %3381 = fcmp olt float %3376, 0xBFE7D4CEC0000000
  br i1 %3381, label %3382, label %3386
; <label>:3382
  %3383 = fadd float %3376, 0x40150A6C00000000
  %3384 = fmul float %3383, 3.000000e+00
  %3385 = fdiv float %3384, 0x40120FD220000000
  br label %3390
; <label>:3386
  %3387 = fadd float %3376, 0x3FE7D4CEC0000000
  %3388 = fmul float %3387, 3.000000e+00
  %3389 = fdiv float %3388, 0x4015AC95C0000000
  br label %3390
; <label>:3390
  %3391 = phi float [ %3385, %3382 ], [ %3389, %3386 ]
  %3392 = fptosi float %3391 to i32
  %3393 = sitofp i32 %3392 to float
  %3394 = fsub float %3391, %3393
  %3395 = icmp eq i32 %3392, 0
  br i1 %3381, label %3396, label %3402
; <label>:3396
  br i1 %3395, label %3407, label %3397
; <label>:3397
  %3398 = icmp eq i32 %3392, 1
  %3399 = select i1 %3398, float -4.000000e+00, float 0xC009424EA0000000
  %3400 = select i1 %3398, float 0xC009424EA0000000, float 0xBFDF0E5600000000
  %3401 = select i1 %3398, float 0xBFDF0E5600000000, float 0x3FFD904FE0000000
  br label %3407
; <label>:3402
  br i1 %3395, label %3407, label %3403
; <label>:3403
  %3404 = icmp eq i32 %3392, 1
  %3405 = select i1 %3404, float 0x4000A5F360000000, float 0x400D585180000000
  %3406 = select i1 %3404, float 0x400D585180000000, float 4.000000e+00
  br label %3407
; <label>:3407
  %3408 = phi float [ -4.000000e+00, %3396 ], [ 0xBFE6FE58E0000000, %3402 ], [ %3399, %3397 ], [ %3405, %3403 ]
  %3409 = phi float [ -4.000000e+00, %3396 ], [ 0x4000A5F360000000, %3402 ], [ %3400, %3397 ], [ %3406, %3403 ]
  %3410 = phi float [ 0xC009424EA0000000, %3396 ], [ 0x400D585180000000, %3402 ], [ %3401, %3397 ], [ 4.000000e+00, %3403 ]
  %3411 = fmul float %3408, 5.000000e-01
  %3412 = call float @dx.op.tertiary.f32(i32 46, float -1.000000e+00, float %3409, float %3411), !dx.precise !20
  %3413 = call float @dx.op.tertiary.f32(i32 46, float 5.000000e-01, float %3410, float %3412), !dx.precise !20
  %3414 = fsub float -0.000000e+00, %3408
  %3415 = call float @dx.op.tertiary.f32(i32 46, float 1.000000e+00, float %3409, float %3414), !dx.precise !20
  %3416 = call float @dx.op.tertiary.f32(i32 46, float 0.000000e+00, float %3410, float %3415), !dx.precise !20
  %3417 = call float @dx.op.tertiary.f32(i32 46, float 5.000000e-01, float %3409, float %3411), !dx.precise !20
  %3418 = call float @dx.op.tertiary.f32(i32 46, float 0.000000e+00, float %3410, float %3417), !dx.precise !20
  %3419 = fmul float %3394, %3394
  %3420 = call float @dx.op.dot3.f32(i32 55, float %3419, float %3394, float 1.000000e+00, float %3413, float %3416, float %3418), !dx.precise !20
  br label %3421
; <label>:3421
  %3422 = phi float [ %3420, %3407 ], [ -4.000000e+00, %3372 ], [ 4.000000e+00, %3378 ]
  %3423 = fmul float %3422, 0x400A934F00000000
  %3424 = call float @dx.op.unary.f32(i32 21, float %3423), !dx.precise !20
  %3425 = fcmp ogt float %3424, 0.000000e+00
  %3426 = select i1 %3425, float %3424, float 0x3F10000000000000
  %3427 = call float @dx.op.unary.f32(i32 23, float %3426), !dx.precise !20
  %3428 = fmul float %3427, 0x3FD3441360000000
  %3429 = fcmp ugt float %3428, 0xC004533280000000
  br i1 %3429, label %3430, label %3497
; <label>:3430
  %3431 = fcmp olt float %3428, %3363
  br i1 %3431, label %3432, label %3491
; <label>:3432
  %3433 = fcmp olt float %3428, 0x3FE5CCBA40000000
  br i1 %3433, label %3434, label %3438
; <label>:3434
  %3435 = fadd float %3428, 0x4004533280000000
  %3436 = fmul float %3435, 7.000000e+00
  %3437 = fdiv float %3436, 0x4009C66100000000
  br label %3443
; <label>:3438
  %3439 = fadd float %3428, 0xBFE5CCBA40000000
  %3440 = fmul float %3439, 7.000000e+00
  %3441 = fadd float %3363, 0xBFE5CCBA40000000
  %3442 = fdiv float %3440, %3441
  br label %3443
; <label>:3443
  %3444 = phi float [ %3437, %3434 ], [ %3442, %3438 ]
  %3445 = fptosi float %3444 to i32
  %3446 = sitofp i32 %3445 to float
  %3447 = fsub float %3444, %3446
  %3448 = icmp eq i32 %3445, 0
  br i1 %3433, label %3449, label %3463
; <label>:3449
  br i1 %3448, label %3477, label %3450
; <label>:3450
  %3451 = icmp eq i32 %3445, 1
  br i1 %3451, label %3477, label %3452
; <label>:3452
  %3453 = icmp eq i32 %3445, 2
  br i1 %3453, label %3477, label %3454
; <label>:3454
  %3455 = icmp eq i32 %3445, 3
  br i1 %3455, label %3477, label %3456
; <label>:3456
  %3457 = icmp eq i32 %3445, 4
  br i1 %3457, label %3477, label %3458
; <label>:3458
  %3459 = icmp eq i32 %3445, 5
  %3460 = select i1 %3459, float 0xBFDCAC0840000000, float 0x3F75379FA0000000
  %3461 = select i1 %3459, float 0x3F75379FA0000000, float 0x3FDCDEF440000000
  %3462 = select i1 %3459, float 0x3FDCDEF440000000, float 0x3FED29FAC0000000
  br label %3477
; <label>:3463
  br i1 %3448, label %3477, label %3464
; <label>:3464
  %3465 = icmp eq i32 %3445, 1
  br i1 %3465, label %3477, label %3466
; <label>:3466
  %3467 = icmp eq i32 %3445, 2
  br i1 %3467, label %3477, label %3468
; <label>:3468
  %3469 = icmp eq i32 %3445, 3
  br i1 %3469, label %3477, label %3470
; <label>:3470
  %3471 = icmp eq i32 %3445, 4
  br i1 %3471, label %3477, label %3472
; <label>:3472
  %3473 = icmp eq i32 %3445, 5
  %3474 = select i1 %3473, float %3356, float %3358
  %3475 = select i1 %3473, float %3358, float %3360
  %3476 = select i1 %3473, float %3360, float %3362
  br label %3477
; <label>:3477
  %3478 = phi float [ 0xBFFB2EFB20000000, %3449 ], [ 0xBFFB2EFB20000000, %3450 ], [ 0xBFF7A57A80000000, %3452 ], [ 0xBFF3AA64C0000000, %3454 ], [ 0xBFEBAC7100000000, %3456 ], [ %3460, %3458 ], [ %3346, %3463 ], [ %3348, %3464 ], [ %3350, %3466 ], [ %3352, %3468 ], [ %3354, %3470 ], [ %3474, %3472 ]
  %3479 = phi float [ 0xBFFB2EFB20000000, %3449 ], [ 0xBFF7A57A80000000, %3450 ], [ 0xBFF3AA64C0000000, %3452 ], [ 0xBFEBAC7100000000, %3454 ], [ 0xBFDCAC0840000000, %3456 ], [ %3461, %3458 ], [ %3348, %3463 ], [ %3350, %3464 ], [ %3352, %3466 ], [ %3354, %3468 ], [ %3356, %3470 ], [ %3475, %3472 ]
  %3480 = phi float [ 0xBFF7A57A80000000, %3449 ], [ 0xBFF3AA64C0000000, %3450 ], [ 0xBFEBAC7100000000, %3452 ], [ 0xBFDCAC0840000000, %3454 ], [ 0x3F75379FA0000000, %3456 ], [ %3462, %3458 ], [ %3350, %3463 ], [ %3352, %3464 ], [ %3354, %3466 ], [ %3356, %3468 ], [ %3358, %3470 ], [ %3476, %3472 ]
  %3481 = fmul float %3478, 5.000000e-01
  %3482 = call float @dx.op.tertiary.f32(i32 46, float -1.000000e+00, float %3479, float %3481), !dx.precise !20
  %3483 = call float @dx.op.tertiary.f32(i32 46, float 5.000000e-01, float %3480, float %3482), !dx.precise !20
  %3484 = fsub float -0.000000e+00, %3478
  %3485 = call float @dx.op.tertiary.f32(i32 46, float 1.000000e+00, float %3479, float %3484), !dx.precise !20
  %3486 = call float @dx.op.tertiary.f32(i32 46, float 0.000000e+00, float %3480, float %3485), !dx.precise !20
  %3487 = call float @dx.op.tertiary.f32(i32 46, float 5.000000e-01, float %3479, float %3481), !dx.precise !20
  %3488 = call float @dx.op.tertiary.f32(i32 46, float 0.000000e+00, float %3480, float %3487), !dx.precise !20
  %3489 = fmul float %3447, %3447
  %3490 = call float @dx.op.dot3.f32(i32 55, float %3489, float %3447, float 1.000000e+00, float %3483, float %3486, float %3488), !dx.precise !20
  br label %3497
; <label>:3491
  %3492 = fsub float %3428, %3363
  %3493 = fmul float %3492, 0.000000e+00
  %3494 = fadd float %3360, %3362
  %3495 = fmul float %3494, 5.000000e-01
  %3496 = fadd float %3495, %3493
  br label %3497
; <label>:3497
  %3498 = phi float [ %3490, %3477 ], [ %3496, %3491 ], [ 0xBFFB2EFB20000000, %3421 ]
  %3499 = fmul float %3498, 0x400A934F00000000
  %3500 = call float @dx.op.unary.f32(i32 21, float %3499), !dx.precise !20
  %3501 = fadd float %3500, 0xBF947AE140000000
  %3502 = fmul float %3501, 0x3FF001B520000000
  br label %3503
; <label>:3503
  %3504 = phi float [ %3371, %3365 ], [ %3502, %3497 ]
  %3505 = fcmp olt float %3102, 0x3F804AAF80000000
  br i1 %3505, label %3506, label %3513
; <label>:3506
  %3507 = fdiv float %3102, 0x3F804AAF80000000
  %3508 = call float @dx.op.unary.f32(i32 23, float %3507), !dx.precise !20
  %3509 = fmul float %3112, %3508
  %3510 = call float @dx.op.unary.f32(i32 21, float %3509), !dx.precise !20
  %3511 = fmul float %3111, %3510
  %3512 = fadd float %3110, %3511
  br label %3644
; <label>:3513
  %3514 = fcmp ogt float %3102, 0.000000e+00
  %3515 = select i1 %3514, float %3102, float 0x3F10000000000000
  %3516 = call float @dx.op.unary.f32(i32 23, float %3515), !dx.precise !20
  %3517 = fmul float %3516, 0x3FD3441360000000
  %3518 = fcmp ugt float %3517, 0xC0150A6C00000000
  br i1 %3518, label %3519, label %3562
; <label>:3519
  %3520 = fcmp olt float %3517, 0x4012B1FBE0000000
  br i1 %3520, label %3521, label %3562
; <label>:3521
  %3522 = fcmp olt float %3517, 0xBFE7D4CEC0000000
  br i1 %3522, label %3523, label %3527
; <label>:3523
  %3524 = fadd float %3517, 0x40150A6C00000000
  %3525 = fmul float %3524, 3.000000e+00
  %3526 = fdiv float %3525, 0x40120FD220000000
  br label %3531
; <label>:3527
  %3528 = fadd float %3517, 0x3FE7D4CEC0000000
  %3529 = fmul float %3528, 3.000000e+00
  %3530 = fdiv float %3529, 0x4015AC95C0000000
  br label %3531
; <label>:3531
  %3532 = phi float [ %3526, %3523 ], [ %3530, %3527 ]
  %3533 = fptosi float %3532 to i32
  %3534 = sitofp i32 %3533 to float
  %3535 = fsub float %3532, %3534
  %3536 = icmp eq i32 %3533, 0
  br i1 %3522, label %3537, label %3543
; <label>:3537
  br i1 %3536, label %3548, label %3538
; <label>:3538
  %3539 = icmp eq i32 %3533, 1
  %3540 = select i1 %3539, float -4.000000e+00, float 0xC009424EA0000000
  %3541 = select i1 %3539, float 0xC009424EA0000000, float 0xBFDF0E5600000000
  %3542 = select i1 %3539, float 0xBFDF0E5600000000, float 0x3FFD904FE0000000
  br label %3548
; <label>:3543
  br i1 %3536, label %3548, label %3544
; <label>:3544
  %3545 = icmp eq i32 %3533, 1
  %3546 = select i1 %3545, float 0x4000A5F360000000, float 0x400D585180000000
  %3547 = select i1 %3545, float 0x400D585180000000, float 4.000000e+00
  br label %3548
; <label>:3548
  %3549 = phi float [ -4.000000e+00, %3537 ], [ 0xBFE6FE58E0000000, %3543 ], [ %3540, %3538 ], [ %3546, %3544 ]
  %3550 = phi float [ -4.000000e+00, %3537 ], [ 0x4000A5F360000000, %3543 ], [ %3541, %3538 ], [ %3547, %3544 ]
  %3551 = phi float [ 0xC009424EA0000000, %3537 ], [ 0x400D585180000000, %3543 ], [ %3542, %3538 ], [ 4.000000e+00, %3544 ]
  %3552 = fmul float %3549, 5.000000e-01
  %3553 = call float @dx.op.tertiary.f32(i32 46, float -1.000000e+00, float %3550, float %3552), !dx.precise !20
  %3554 = call float @dx.op.tertiary.f32(i32 46, float 5.000000e-01, float %3551, float %3553), !dx.precise !20
  %3555 = fsub float -0.000000e+00, %3549
  %3556 = call float @dx.op.tertiary.f32(i32 46, float 1.000000e+00, float %3550, float %3555), !dx.precise !20
  %3557 = call float @dx.op.tertiary.f32(i32 46, float 0.000000e+00, float %3551, float %3556), !dx.precise !20
  %3558 = call float @dx.op.tertiary.f32(i32 46, float 5.000000e-01, float %3550, float %3552), !dx.precise !20
  %3559 = call float @dx.op.tertiary.f32(i32 46, float 0.000000e+00, float %3551, float %3558), !dx.precise !20
  %3560 = fmul float %3535, %3535
  %3561 = call float @dx.op.dot3.f32(i32 55, float %3560, float %3535, float 1.000000e+00, float %3554, float %3557, float %3559), !dx.precise !20
  br label %3562
; <label>:3562
  %3563 = phi float [ %3561, %3548 ], [ -4.000000e+00, %3513 ], [ 4.000000e+00, %3519 ]
  %3564 = fmul float %3563, 0x400A934F00000000
  %3565 = call float @dx.op.unary.f32(i32 21, float %3564), !dx.precise !20
  %3566 = fcmp ogt float %3565, 0.000000e+00
  %3567 = select i1 %3566, float %3565, float 0x3F10000000000000
  %3568 = call float @dx.op.unary.f32(i32 23, float %3567), !dx.precise !20
  %3569 = fmul float %3568, 0x3FD3441360000000
  %3570 = fcmp ugt float %3569, 0xC004533280000000
  br i1 %3570, label %3571, label %3638
; <label>:3571
  %3572 = fcmp olt float %3569, %3363
  br i1 %3572, label %3573, label %3632
; <label>:3573
  %3574 = fcmp olt float %3569, 0x3FE5CCBA40000000
  br i1 %3574, label %3575, label %3579
; <label>:3575
  %3576 = fadd float %3569, 0x4004533280000000
  %3577 = fmul float %3576, 7.000000e+00
  %3578 = fdiv float %3577, 0x4009C66100000000
  br label %3584
; <label>:3579
  %3580 = fadd float %3569, 0xBFE5CCBA40000000
  %3581 = fmul float %3580, 7.000000e+00
  %3582 = fadd float %3363, 0xBFE5CCBA40000000
  %3583 = fdiv float %3581, %3582
  br label %3584
; <label>:3584
  %3585 = phi float [ %3578, %3575 ], [ %3583, %3579 ]
  %3586 = fptosi float %3585 to i32
  %3587 = sitofp i32 %3586 to float
  %3588 = fsub float %3585, %3587
  %3589 = icmp eq i32 %3586, 0
  br i1 %3574, label %3590, label %3604
; <label>:3590
  br i1 %3589, label %3618, label %3591
; <label>:3591
  %3592 = icmp eq i32 %3586, 1
  br i1 %3592, label %3618, label %3593
; <label>:3593
  %3594 = icmp eq i32 %3586, 2
  br i1 %3594, label %3618, label %3595
; <label>:3595
  %3596 = icmp eq i32 %3586, 3
  br i1 %3596, label %3618, label %3597
; <label>:3597
  %3598 = icmp eq i32 %3586, 4
  br i1 %3598, label %3618, label %3599
; <label>:3599
  %3600 = icmp eq i32 %3586, 5
  %3601 = select i1 %3600, float 0xBFDCAC0840000000, float 0x3F75379FA0000000
  %3602 = select i1 %3600, float 0x3F75379FA0000000, float 0x3FDCDEF440000000
  %3603 = select i1 %3600, float 0x3FDCDEF440000000, float 0x3FED29FAC0000000
  br label %3618
; <label>:3604
  br i1 %3589, label %3618, label %3605
; <label>:3605
  %3606 = icmp eq i32 %3586, 1
  br i1 %3606, label %3618, label %3607
; <label>:3607
  %3608 = icmp eq i32 %3586, 2
  br i1 %3608, label %3618, label %3609
; <label>:3609
  %3610 = icmp eq i32 %3586, 3
  br i1 %3610, label %3618, label %3611
; <label>:3611
  %3612 = icmp eq i32 %3586, 4
  br i1 %3612, label %3618, label %3613
; <label>:3613
  %3614 = icmp eq i32 %3586, 5
  %3615 = select i1 %3614, float %3356, float %3358
  %3616 = select i1 %3614, float %3358, float %3360
  %3617 = select i1 %3614, float %3360, float %3362
  br label %3618
; <label>:3618
  %3619 = phi float [ 0xBFFB2EFB20000000, %3590 ], [ 0xBFFB2EFB20000000, %3591 ], [ 0xBFF7A57A80000000, %3593 ], [ 0xBFF3AA64C0000000, %3595 ], [ 0xBFEBAC7100000000, %3597 ], [ %3601, %3599 ], [ %3346, %3604 ], [ %3348, %3605 ], [ %3350, %3607 ], [ %3352, %3609 ], [ %3354, %3611 ], [ %3615, %3613 ]
  %3620 = phi float [ 0xBFFB2EFB20000000, %3590 ], [ 0xBFF7A57A80000000, %3591 ], [ 0xBFF3AA64C0000000, %3593 ], [ 0xBFEBAC7100000000, %3595 ], [ 0xBFDCAC0840000000, %3597 ], [ %3602, %3599 ], [ %3348, %3604 ], [ %3350, %3605 ], [ %3352, %3607 ], [ %3354, %3609 ], [ %3356, %3611 ], [ %3616, %3613 ]
  %3621 = phi float [ 0xBFF7A57A80000000, %3590 ], [ 0xBFF3AA64C0000000, %3591 ], [ 0xBFEBAC7100000000, %3593 ], [ 0xBFDCAC0840000000, %3595 ], [ 0x3F75379FA0000000, %3597 ], [ %3603, %3599 ], [ %3350, %3604 ], [ %3352, %3605 ], [ %3354, %3607 ], [ %3356, %3609 ], [ %3358, %3611 ], [ %3617, %3613 ]
  %3622 = fmul float %3619, 5.000000e-01
  %3623 = call float @dx.op.tertiary.f32(i32 46, float -1.000000e+00, float %3620, float %3622), !dx.precise !20
  %3624 = call float @dx.op.tertiary.f32(i32 46, float 5.000000e-01, float %3621, float %3623), !dx.precise !20
  %3625 = fsub float -0.000000e+00, %3619
  %3626 = call float @dx.op.tertiary.f32(i32 46, float 1.000000e+00, float %3620, float %3625), !dx.precise !20
  %3627 = call float @dx.op.tertiary.f32(i32 46, float 0.000000e+00, float %3621, float %3626), !dx.precise !20
  %3628 = call float @dx.op.tertiary.f32(i32 46, float 5.000000e-01, float %3620, float %3622), !dx.precise !20
  %3629 = call float @dx.op.tertiary.f32(i32 46, float 0.000000e+00, float %3621, float %3628), !dx.precise !20
  %3630 = fmul float %3588, %3588
  %3631 = call float @dx.op.dot3.f32(i32 55, float %3630, float %3588, float 1.000000e+00, float %3624, float %3627, float %3629), !dx.precise !20
  br label %3638
; <label>:3632
  %3633 = fsub float %3569, %3363
  %3634 = fmul float %3633, 0.000000e+00
  %3635 = fadd float %3360, %3362
  %3636 = fmul float %3635, 5.000000e-01
  %3637 = fadd float %3636, %3634
  br label %3638
; <label>:3638
  %3639 = phi float [ %3631, %3618 ], [ %3637, %3632 ], [ 0xBFFB2EFB20000000, %3562 ]
  %3640 = fmul float %3639, 0x400A934F00000000
  %3641 = call float @dx.op.unary.f32(i32 21, float %3640), !dx.precise !20
  %3642 = fadd float %3641, 0xBF947AE140000000
  %3643 = fmul float %3642, 0x3FF001B520000000
  br label %3644
; <label>:3644
  %3645 = phi float [ %3512, %3506 ], [ %3643, %3638 ]
  %3646 = fcmp olt float %3103, 0x3F804AAF80000000
  br i1 %3646, label %3647, label %3654
; <label>:3647
  %3648 = fdiv float %3103, 0x3F804AAF80000000
  %3649 = call float @dx.op.unary.f32(i32 23, float %3648), !dx.precise !20
  %3650 = fmul float %3112, %3649
  %3651 = call float @dx.op.unary.f32(i32 21, float %3650), !dx.precise !20
  %3652 = fmul float %3111, %3651
  %3653 = fadd float %3110, %3652
  br label %3785
; <label>:3654
  %3655 = fcmp ogt float %3103, 0.000000e+00
  %3656 = select i1 %3655, float %3103, float 0x3F10000000000000
  %3657 = call float @dx.op.unary.f32(i32 23, float %3656), !dx.precise !20
  %3658 = fmul float %3657, 0x3FD3441360000000
  %3659 = fcmp ugt float %3658, 0xC0150A6C00000000
  br i1 %3659, label %3660, label %3703
; <label>:3660
  %3661 = fcmp olt float %3658, 0x4012B1FBE0000000
  br i1 %3661, label %3662, label %3703
; <label>:3662
  %3663 = fcmp olt float %3658, 0xBFE7D4CEC0000000
  br i1 %3663, label %3664, label %3668
; <label>:3664
  %3665 = fadd float %3658, 0x40150A6C00000000
  %3666 = fmul float %3665, 3.000000e+00
  %3667 = fdiv float %3666, 0x40120FD220000000
  br label %3672
; <label>:3668
  %3669 = fadd float %3658, 0x3FE7D4CEC0000000
  %3670 = fmul float %3669, 3.000000e+00
  %3671 = fdiv float %3670, 0x4015AC95C0000000
  br label %3672
; <label>:3672
  %3673 = phi float [ %3667, %3664 ], [ %3671, %3668 ]
  %3674 = fptosi float %3673 to i32
  %3675 = sitofp i32 %3674 to float
  %3676 = fsub float %3673, %3675
  %3677 = icmp eq i32 %3674, 0
  br i1 %3663, label %3678, label %3684
; <label>:3678
  br i1 %3677, label %3689, label %3679
; <label>:3679
  %3680 = icmp eq i32 %3674, 1
  %3681 = select i1 %3680, float -4.000000e+00, float 0xC009424EA0000000
  %3682 = select i1 %3680, float 0xC009424EA0000000, float 0xBFDF0E5600000000
  %3683 = select i1 %3680, float 0xBFDF0E5600000000, float 0x3FFD904FE0000000
  br label %3689
; <label>:3684
  br i1 %3677, label %3689, label %3685
; <label>:3685
  %3686 = icmp eq i32 %3674, 1
  %3687 = select i1 %3686, float 0x4000A5F360000000, float 0x400D585180000000
  %3688 = select i1 %3686, float 0x400D585180000000, float 4.000000e+00
  br label %3689
; <label>:3689
  %3690 = phi float [ -4.000000e+00, %3678 ], [ 0xBFE6FE58E0000000, %3684 ], [ %3681, %3679 ], [ %3687, %3685 ]
  %3691 = phi float [ -4.000000e+00, %3678 ], [ 0x4000A5F360000000, %3684 ], [ %3682, %3679 ], [ %3688, %3685 ]
  %3692 = phi float [ 0xC009424EA0000000, %3678 ], [ 0x400D585180000000, %3684 ], [ %3683, %3679 ], [ 4.000000e+00, %3685 ]
  %3693 = fmul float %3690, 5.000000e-01
  %3694 = call float @dx.op.tertiary.f32(i32 46, float -1.000000e+00, float %3691, float %3693), !dx.precise !20
  %3695 = call float @dx.op.tertiary.f32(i32 46, float 5.000000e-01, float %3692, float %3694), !dx.precise !20
  %3696 = fsub float -0.000000e+00, %3690
  %3697 = call float @dx.op.tertiary.f32(i32 46, float 1.000000e+00, float %3691, float %3696), !dx.precise !20
  %3698 = call float @dx.op.tertiary.f32(i32 46, float 0.000000e+00, float %3692, float %3697), !dx.precise !20
  %3699 = call float @dx.op.tertiary.f32(i32 46, float 5.000000e-01, float %3691, float %3693), !dx.precise !20
  %3700 = call float @dx.op.tertiary.f32(i32 46, float 0.000000e+00, float %3692, float %3699), !dx.precise !20
  %3701 = fmul float %3676, %3676
  %3702 = call float @dx.op.dot3.f32(i32 55, float %3701, float %3676, float 1.000000e+00, float %3695, float %3698, float %3700), !dx.precise !20
  br label %3703
; <label>:3703
  %3704 = phi float [ %3702, %3689 ], [ -4.000000e+00, %3654 ], [ 4.000000e+00, %3660 ]
  %3705 = fmul float %3704, 0x400A934F00000000
  %3706 = call float @dx.op.unary.f32(i32 21, float %3705), !dx.precise !20
  %3707 = fcmp ogt float %3706, 0.000000e+00
  %3708 = select i1 %3707, float %3706, float 0x3F10000000000000
  %3709 = call float @dx.op.unary.f32(i32 23, float %3708), !dx.precise !20
  %3710 = fmul float %3709, 0x3FD3441360000000
  %3711 = fcmp ugt float %3710, 0xC004533280000000
  br i1 %3711, label %3712, label %3779
; <label>:3712
  %3713 = fcmp olt float %3710, %3363
  br i1 %3713, label %3714, label %3773
; <label>:3714
  %3715 = fcmp olt float %3710, 0x3FE5CCBA40000000
  br i1 %3715, label %3716, label %3720
; <label>:3716
  %3717 = fadd float %3710, 0x4004533280000000
  %3718 = fmul float %3717, 7.000000e+00
  %3719 = fdiv float %3718, 0x4009C66100000000
  br label %3725
; <label>:3720
  %3721 = fadd float %3710, 0xBFE5CCBA40000000
  %3722 = fmul float %3721, 7.000000e+00
  %3723 = fadd float %3363, 0xBFE5CCBA40000000
  %3724 = fdiv float %3722, %3723
  br label %3725
; <label>:3725
  %3726 = phi float [ %3719, %3716 ], [ %3724, %3720 ]
  %3727 = fptosi float %3726 to i32
  %3728 = sitofp i32 %3727 to float
  %3729 = fsub float %3726, %3728
  %3730 = icmp eq i32 %3727, 0
  br i1 %3715, label %3731, label %3745
; <label>:3731
  br i1 %3730, label %3759, label %3732
; <label>:3732
  %3733 = icmp eq i32 %3727, 1
  br i1 %3733, label %3759, label %3734
; <label>:3734
  %3735 = icmp eq i32 %3727, 2
  br i1 %3735, label %3759, label %3736
; <label>:3736
  %3737 = icmp eq i32 %3727, 3
  br i1 %3737, label %3759, label %3738
; <label>:3738
  %3739 = icmp eq i32 %3727, 4
  br i1 %3739, label %3759, label %3740
; <label>:3740
  %3741 = icmp eq i32 %3727, 5
  %3742 = select i1 %3741, float 0xBFDCAC0840000000, float 0x3F75379FA0000000
  %3743 = select i1 %3741, float 0x3F75379FA0000000, float 0x3FDCDEF440000000
  %3744 = select i1 %3741, float 0x3FDCDEF440000000, float 0x3FED29FAC0000000
  br label %3759
; <label>:3745
  br i1 %3730, label %3759, label %3746
; <label>:3746
  %3747 = icmp eq i32 %3727, 1
  br i1 %3747, label %3759, label %3748
; <label>:3748
  %3749 = icmp eq i32 %3727, 2
  br i1 %3749, label %3759, label %3750
; <label>:3750
  %3751 = icmp eq i32 %3727, 3
  br i1 %3751, label %3759, label %3752
; <label>:3752
  %3753 = icmp eq i32 %3727, 4
  br i1 %3753, label %3759, label %3754
; <label>:3754
  %3755 = icmp eq i32 %3727, 5
  %3756 = select i1 %3755, float %3356, float %3358
  %3757 = select i1 %3755, float %3358, float %3360
  %3758 = select i1 %3755, float %3360, float %3362
  br label %3759
; <label>:3759
  %3760 = phi float [ 0xBFFB2EFB20000000, %3731 ], [ 0xBFFB2EFB20000000, %3732 ], [ 0xBFF7A57A80000000, %3734 ], [ 0xBFF3AA64C0000000, %3736 ], [ 0xBFEBAC7100000000, %3738 ], [ %3742, %3740 ], [ %3346, %3745 ], [ %3348, %3746 ], [ %3350, %3748 ], [ %3352, %3750 ], [ %3354, %3752 ], [ %3756, %3754 ]
  %3761 = phi float [ 0xBFFB2EFB20000000, %3731 ], [ 0xBFF7A57A80000000, %3732 ], [ 0xBFF3AA64C0000000, %3734 ], [ 0xBFEBAC7100000000, %3736 ], [ 0xBFDCAC0840000000, %3738 ], [ %3743, %3740 ], [ %3348, %3745 ], [ %3350, %3746 ], [ %3352, %3748 ], [ %3354, %3750 ], [ %3356, %3752 ], [ %3757, %3754 ]
  %3762 = phi float [ 0xBFF7A57A80000000, %3731 ], [ 0xBFF3AA64C0000000, %3732 ], [ 0xBFEBAC7100000000, %3734 ], [ 0xBFDCAC0840000000, %3736 ], [ 0x3F75379FA0000000, %3738 ], [ %3744, %3740 ], [ %3350, %3745 ], [ %3352, %3746 ], [ %3354, %3748 ], [ %3356, %3750 ], [ %3358, %3752 ], [ %3758, %3754 ]
  %3763 = fmul float %3760, 5.000000e-01
  %3764 = call float @dx.op.tertiary.f32(i32 46, float -1.000000e+00, float %3761, float %3763), !dx.precise !20
  %3765 = call float @dx.op.tertiary.f32(i32 46, float 5.000000e-01, float %3762, float %3764), !dx.precise !20
  %3766 = fsub float -0.000000e+00, %3760
  %3767 = call float @dx.op.tertiary.f32(i32 46, float 1.000000e+00, float %3761, float %3766), !dx.precise !20
  %3768 = call float @dx.op.tertiary.f32(i32 46, float 0.000000e+00, float %3762, float %3767), !dx.precise !20
  %3769 = call float @dx.op.tertiary.f32(i32 46, float 5.000000e-01, float %3761, float %3763), !dx.precise !20
  %3770 = call float @dx.op.tertiary.f32(i32 46, float 0.000000e+00, float %3762, float %3769), !dx.precise !20
  %3771 = fmul float %3729, %3729
  %3772 = call float @dx.op.dot3.f32(i32 55, float %3771, float %3729, float 1.000000e+00, float %3765, float %3768, float %3770), !dx.precise !20
  br label %3779
; <label>:3773
  %3774 = fsub float %3710, %3363
  %3775 = fmul float %3774, 0.000000e+00
  %3776 = fadd float %3360, %3362
  %3777 = fmul float %3776, 5.000000e-01
  %3778 = fadd float %3777, %3775
  br label %3779
; <label>:3779
  %3780 = phi float [ %3772, %3759 ], [ %3778, %3773 ], [ 0xBFFB2EFB20000000, %3703 ]
  %3781 = fmul float %3780, 0x400A934F00000000
  %3782 = call float @dx.op.unary.f32(i32 21, float %3781), !dx.precise !20
  %3783 = fadd float %3782, 0xBF947AE140000000
  %3784 = fmul float %3783, 0x3FF001B520000000
  br label %3785
; <label>:3785
  %3786 = phi float [ %3653, %3647 ], [ %3784, %3779 ]
  br i1 %45, label %3787, label %3947
; <label>:3787
  %3788 = call float @dx.op.dot3.f32(i32 55, float %3101, float %3102, float %3103, float 0x3FD16C3200000000, float 0x3FE59213E0000000, float 0x3FAB7D3140000000), !dx.precise !20
  %3789 = fcmp olt float %3788, 0x3F804AAF80000000
  br i1 %3789, label %3790, label %3797
; <label>:3790
  %3791 = fdiv float %3788, 0x3F804AAF80000000
  %3792 = call float @dx.op.unary.f32(i32 23, float %3791), !dx.precise !20
  %3793 = fmul float %3112, %3792
  %3794 = call float @dx.op.unary.f32(i32 21, float %3793), !dx.precise !20
  %3795 = fmul float %3111, %3794
  %3796 = fadd float %3110, %3795
  br label %3928
; <label>:3797
  %3798 = fcmp ogt float %3788, 0.000000e+00
  %3799 = select i1 %3798, float %3788, float 0x3F10000000000000
  %3800 = call float @dx.op.unary.f32(i32 23, float %3799), !dx.precise !20
  %3801 = fmul float %3800, 0x3FD3441360000000
  %3802 = fcmp ugt float %3801, 0xC0150A6C00000000
  br i1 %3802, label %3803, label %3846
; <label>:3803
  %3804 = fcmp olt float %3801, 0x4012B1FBE0000000
  br i1 %3804, label %3805, label %3846
; <label>:3805
  %3806 = fcmp olt float %3801, 0xBFE7D4CEC0000000
  br i1 %3806, label %3807, label %3811
; <label>:3807
  %3808 = fadd float %3801, 0x40150A6C00000000
  %3809 = fmul float %3808, 3.000000e+00
  %3810 = fdiv float %3809, 0x40120FD220000000
  br label %3815
; <label>:3811
  %3812 = fadd float %3801, 0x3FE7D4CEC0000000
  %3813 = fmul float %3812, 3.000000e+00
  %3814 = fdiv float %3813, 0x4015AC95C0000000
  br label %3815
; <label>:3815
  %3816 = phi float [ %3810, %3807 ], [ %3814, %3811 ]
  %3817 = fptosi float %3816 to i32
  %3818 = sitofp i32 %3817 to float
  %3819 = fsub float %3816, %3818
  %3820 = icmp eq i32 %3817, 0
  br i1 %3806, label %3821, label %3827
; <label>:3821
  br i1 %3820, label %3832, label %3822
; <label>:3822
  %3823 = icmp eq i32 %3817, 1
  %3824 = select i1 %3823, float -4.000000e+00, float 0xC009424EA0000000
  %3825 = select i1 %3823, float 0xC009424EA0000000, float 0xBFDF0E5600000000
  %3826 = select i1 %3823, float 0xBFDF0E5600000000, float 0x3FFD904FE0000000
  br label %3832
; <label>:3827
  br i1 %3820, label %3832, label %3828
; <label>:3828
  %3829 = icmp eq i32 %3817, 1
  %3830 = select i1 %3829, float 0x4000A5F360000000, float 0x400D585180000000
  %3831 = select i1 %3829, float 0x400D585180000000, float 4.000000e+00
  br label %3832
; <label>:3832
  %3833 = phi float [ -4.000000e+00, %3821 ], [ 0xBFE6FE58E0000000, %3827 ], [ %3824, %3822 ], [ %3830, %3828 ]
  %3834 = phi float [ -4.000000e+00, %3821 ], [ 0x4000A5F360000000, %3827 ], [ %3825, %3822 ], [ %3831, %3828 ]
  %3835 = phi float [ 0xC009424EA0000000, %3821 ], [ 0x400D585180000000, %3827 ], [ %3826, %3822 ], [ 4.000000e+00, %3828 ]
  %3836 = fmul float %3833, 5.000000e-01
  %3837 = call float @dx.op.tertiary.f32(i32 46, float -1.000000e+00, float %3834, float %3836), !dx.precise !20
  %3838 = call float @dx.op.tertiary.f32(i32 46, float 5.000000e-01, float %3835, float %3837), !dx.precise !20
  %3839 = fsub float -0.000000e+00, %3833
  %3840 = call float @dx.op.tertiary.f32(i32 46, float 1.000000e+00, float %3834, float %3839), !dx.precise !20
  %3841 = call float @dx.op.tertiary.f32(i32 46, float 0.000000e+00, float %3835, float %3840), !dx.precise !20
  %3842 = call float @dx.op.tertiary.f32(i32 46, float 5.000000e-01, float %3834, float %3836), !dx.precise !20
  %3843 = call float @dx.op.tertiary.f32(i32 46, float 0.000000e+00, float %3835, float %3842), !dx.precise !20
  %3844 = fmul float %3819, %3819
  %3845 = call float @dx.op.dot3.f32(i32 55, float %3844, float %3819, float 1.000000e+00, float %3838, float %3841, float %3843), !dx.precise !20
  br label %3846
; <label>:3846
  %3847 = phi float [ %3845, %3832 ], [ -4.000000e+00, %3797 ], [ 4.000000e+00, %3803 ]
  %3848 = fmul float %3847, 0x400A934F00000000
  %3849 = call float @dx.op.unary.f32(i32 21, float %3848), !dx.precise !20
  %3850 = fcmp ogt float %3849, 0.000000e+00
  %3851 = select i1 %3850, float %3849, float 0x3F10000000000000
  %3852 = call float @dx.op.unary.f32(i32 23, float %3851), !dx.precise !20
  %3853 = fmul float %3852, 0x3FD3441360000000
  %3854 = fcmp ugt float %3853, 0xC004533280000000
  br i1 %3854, label %3855, label %3922
; <label>:3855
  %3856 = fcmp olt float %3853, %3363
  br i1 %3856, label %3857, label %3916
; <label>:3857
  %3858 = fcmp olt float %3853, 0x3FE5CCBA40000000
  br i1 %3858, label %3859, label %3863
; <label>:3859
  %3860 = fadd float %3853, 0x4004533280000000
  %3861 = fmul float %3860, 7.000000e+00
  %3862 = fdiv float %3861, 0x4009C66100000000
  br label %3868
; <label>:3863
  %3864 = fadd float %3853, 0xBFE5CCBA40000000
  %3865 = fmul float %3864, 7.000000e+00
  %3866 = fadd float %3363, 0xBFE5CCBA40000000
  %3867 = fdiv float %3865, %3866
  br label %3868
; <label>:3868
  %3869 = phi float [ %3862, %3859 ], [ %3867, %3863 ]
  %3870 = fptosi float %3869 to i32
  %3871 = sitofp i32 %3870 to float
  %3872 = fsub float %3869, %3871
  %3873 = icmp eq i32 %3870, 0
  br i1 %3858, label %3874, label %3888
; <label>:3874
  br i1 %3873, label %3902, label %3875
; <label>:3875
  %3876 = icmp eq i32 %3870, 1
  br i1 %3876, label %3902, label %3877
; <label>:3877
  %3878 = icmp eq i32 %3870, 2
  br i1 %3878, label %3902, label %3879
; <label>:3879
  %3880 = icmp eq i32 %3870, 3
  br i1 %3880, label %3902, label %3881
; <label>:3881
  %3882 = icmp eq i32 %3870, 4
  br i1 %3882, label %3902, label %3883
; <label>:3883
  %3884 = icmp eq i32 %3870, 5
  %3885 = select i1 %3884, float 0xBFDCAC0840000000, float 0x3F75379FA0000000
  %3886 = select i1 %3884, float 0x3F75379FA0000000, float 0x3FDCDEF440000000
  %3887 = select i1 %3884, float 0x3FDCDEF440000000, float 0x3FED29FAC0000000
  br label %3902
; <label>:3888
  br i1 %3873, label %3902, label %3889
; <label>:3889
  %3890 = icmp eq i32 %3870, 1
  br i1 %3890, label %3902, label %3891
; <label>:3891
  %3892 = icmp eq i32 %3870, 2
  br i1 %3892, label %3902, label %3893
; <label>:3893
  %3894 = icmp eq i32 %3870, 3
  br i1 %3894, label %3902, label %3895
; <label>:3895
  %3896 = icmp eq i32 %3870, 4
  br i1 %3896, label %3902, label %3897
; <label>:3897
  %3898 = icmp eq i32 %3870, 5
  %3899 = select i1 %3898, float %3356, float %3358
  %3900 = select i1 %3898, float %3358, float %3360
  %3901 = select i1 %3898, float %3360, float %3362
  br label %3902
; <label>:3902
  %3903 = phi float [ 0xBFFB2EFB20000000, %3874 ], [ 0xBFFB2EFB20000000, %3875 ], [ 0xBFF7A57A80000000, %3877 ], [ 0xBFF3AA64C0000000, %3879 ], [ 0xBFEBAC7100000000, %3881 ], [ %3885, %3883 ], [ %3346, %3888 ], [ %3348, %3889 ], [ %3350, %3891 ], [ %3352, %3893 ], [ %3354, %3895 ], [ %3899, %3897 ]
  %3904 = phi float [ 0xBFFB2EFB20000000, %3874 ], [ 0xBFF7A57A80000000, %3875 ], [ 0xBFF3AA64C0000000, %3877 ], [ 0xBFEBAC7100000000, %3879 ], [ 0xBFDCAC0840000000, %3881 ], [ %3886, %3883 ], [ %3348, %3888 ], [ %3350, %3889 ], [ %3352, %3891 ], [ %3354, %3893 ], [ %3356, %3895 ], [ %3900, %3897 ]
  %3905 = phi float [ 0xBFF7A57A80000000, %3874 ], [ 0xBFF3AA64C0000000, %3875 ], [ 0xBFEBAC7100000000, %3877 ], [ 0xBFDCAC0840000000, %3879 ], [ 0x3F75379FA0000000, %3881 ], [ %3887, %3883 ], [ %3350, %3888 ], [ %3352, %3889 ], [ %3354, %3891 ], [ %3356, %3893 ], [ %3358, %3895 ], [ %3901, %3897 ]
  %3906 = fmul float %3903, 5.000000e-01
  %3907 = call float @dx.op.tertiary.f32(i32 46, float -1.000000e+00, float %3904, float %3906), !dx.precise !20
  %3908 = call float @dx.op.tertiary.f32(i32 46, float 5.000000e-01, float %3905, float %3907), !dx.precise !20
  %3909 = fsub float -0.000000e+00, %3903
  %3910 = call float @dx.op.tertiary.f32(i32 46, float 1.000000e+00, float %3904, float %3909), !dx.precise !20
  %3911 = call float @dx.op.tertiary.f32(i32 46, float 0.000000e+00, float %3905, float %3910), !dx.precise !20
  %3912 = call float @dx.op.tertiary.f32(i32 46, float 5.000000e-01, float %3904, float %3906), !dx.precise !20
  %3913 = call float @dx.op.tertiary.f32(i32 46, float 0.000000e+00, float %3905, float %3912), !dx.precise !20
  %3914 = fmul float %3872, %3872
  %3915 = call float @dx.op.dot3.f32(i32 55, float %3914, float %3872, float 1.000000e+00, float %3908, float %3911, float %3913), !dx.precise !20
  br label %3922
; <label>:3916
  %3917 = fsub float %3853, %3363
  %3918 = fmul float %3917, 0.000000e+00
  %3919 = fadd float %3360, %3362
  %3920 = fmul float %3919, 5.000000e-01
  %3921 = fadd float %3920, %3918
  br label %3922
; <label>:3922
  %3923 = phi float [ %3915, %3902 ], [ %3921, %3916 ], [ 0xBFFB2EFB20000000, %3846 ]
  %3924 = fmul float %3923, 0x400A934F00000000
  %3925 = call float @dx.op.unary.f32(i32 21, float %3924), !dx.precise !20
  %3926 = fadd float %3925, 0xBF947AE140000000
  %3927 = fmul float %3926, 0x3FF001B520000000
  br label %3928
; <label>:3928
  %3929 = phi float [ %3796, %3790 ], [ %3927, %3922 ]
  %3930 = call float @dx.op.binary.f32(i32 35, float %3788, float 0x3E45798EE0000000), !dx.precise !20
  %3931 = fdiv float %3929, %3930
  %3932 = fmul float %3101, %3931
  %3933 = fmul float %3102, %3931
  %3934 = fmul float %3103, %3931
  %3935 = fsub float %3932, %3504
  %3936 = fsub float %3933, %3645
  %3937 = fsub float %3934, %3786
  %3938 = fmul float %48, %3935
  %3939 = fmul float %48, %3936
  %3940 = fmul float %48, %3937
  %3941 = fadd float %3504, %3938
  %3942 = fadd float %3645, %3939
  %3943 = fadd float %3786, %3940
  %3944 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %3941), !dx.precise !20
  %3945 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %3942), !dx.precise !20
  %3946 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %3943), !dx.precise !20
  br label %3947
; <label>:3947
  %3948 = phi float [ %3944, %3928 ], [ %3504, %3785 ]
  %3949 = phi float [ %3945, %3928 ], [ %3645, %3785 ]
  %3950 = phi float [ %3946, %3928 ], [ %3786, %3785 ]
  %3951 = fcmp ogt float %57, 0.000000e+00
  br i1 %3951, label %3952, label %4153
; <label>:3952
  %3953 = fmul float %3948, 0x3FE532D320000000
  %3954 = call float @dx.op.tertiary.f32(i32 46, float 0x3FC1270CC0000000, float %3949, float %3953), !dx.precise !20
  %3955 = call float @dx.op.tertiary.f32(i32 46, float 0x3FC3FDF540000000, float %3950, float %3954), !dx.precise !20
  %3956 = fmul float %3948, 0x3FD16C3200000000
  %3957 = call float @dx.op.tertiary.f32(i32 46, float 0x3FE59213E0000000, float %3949, float %3956), !dx.precise !20
  %3958 = call float @dx.op.tertiary.f32(i32 46, float 0x3FAB7D3140000000, float %3950, float %3957), !dx.precise !20
  %3959 = fmul float %3948, 0xBF76D571A0000000
  %3960 = call float @dx.op.tertiary.f32(i32 46, float 0x3F70A1FCE0000000, float %3949, float %3959), !dx.precise !20
  %3961 = call float @dx.op.tertiary.f32(i32 46, float 0x3FF02A5960000000, float %3950, float %3960), !dx.precise !20
  %3962 = fmul float %3955, 0x3FFB776740000000
  %3963 = call float @dx.op.tertiary.f32(i32 46, float 0xBFD6C34F60000000, float %3958, float %3962), !dx.precise !20
  %3964 = call float @dx.op.tertiary.f32(i32 46, float 0xBFD0372740000000, float %3961, float %3963), !dx.precise !20
  %3965 = fmul float %3955, 0xBFE5557A60000000
  %3966 = call float @dx.op.tertiary.f32(i32 46, float 0x3FF9DD1B60000000, float %3958, float %3965), !dx.precise !20
  %3967 = call float @dx.op.tertiary.f32(i32 46, float 0x3F9025A140000000, float %3961, float %3966), !dx.precise !20
  %3968 = fmul float %3955, 0x3F92102EC0000000
  %3969 = call float @dx.op.tertiary.f32(i32 46, float 0xBFA5E607A0000000, float %3958, float %3968), !dx.precise !20
  %3970 = call float @dx.op.tertiary.f32(i32 46, float 0x3FEE25B580000000, float %3961, float %3969), !dx.precise !20
  %3971 = fmul float %3964, 0x3FDA600000000000
  %3972 = call float @dx.op.tertiary.f32(i32 46, float 0x3FE0C40000000000, float %3967, float %3971), !dx.precise !20
  %3973 = call float @dx.op.tertiary.f32(i32 46, float 0x3FB0600000000000, float %3970, float %3972), !dx.precise !20
  %3974 = fmul float %3964, 0x3FC5580000000000
  %3975 = call float @dx.op.tertiary.f32(i32 46, float 0x3FE70E0000000000, float %3967, float %3974), !dx.precise !20
  %3976 = call float @dx.op.tertiary.f32(i32 46, float 0x3FBCE00000000000, float %3970, float %3975), !dx.precise !20
  %3977 = fmul float %3964, 0x3F98C00000000000
  %3978 = call float @dx.op.tertiary.f32(i32 46, float 0x3FB3500000000000, float %3967, float %3977), !dx.precise !20
  %3979 = call float @dx.op.tertiary.f32(i32 46, float 0x3FECD00000000000, float %3970, float %3978), !dx.precise !20
  %3980 = fmul float %3973, 0x4000AAAAA0000000
  %3981 = fmul float %3976, 0x4000AAAAA0000000
  %3982 = fmul float %3979, 0x4000AAAAA0000000
  %3983 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %3980), !dx.precise !20
  %3984 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %3981), !dx.precise !20
  %3985 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %3982), !dx.precise !20
  %3986 = call float @dx.op.binary.f32(i32 35, float %3983, float 0.000000e+00), !dx.precise !20
  %3987 = call float @dx.op.binary.f32(i32 35, float %3984, float 0.000000e+00), !dx.precise !20
  %3988 = call float @dx.op.binary.f32(i32 35, float %3985, float 0.000000e+00), !dx.precise !20
  %3989 = fmul float %3986, 0x3F1A36E2E0000000
  %3990 = fmul float %3987, 0x3F1A36E2E0000000
  %3991 = fmul float %3988, 0x3F1A36E2E0000000
  %3992 = call float @dx.op.unary.f32(i32 23, float %3989), !dx.precise !20
  %3993 = call float @dx.op.unary.f32(i32 23, float %3990), !dx.precise !20
  %3994 = call float @dx.op.unary.f32(i32 23, float %3991), !dx.precise !20
  %3995 = fmul float %3992, 0x3FC4640000000000
  %3996 = fmul float %3993, 0x3FC4640000000000
  %3997 = fmul float %3994, 0x3FC4640000000000
  %3998 = call float @dx.op.unary.f32(i32 21, float %3995), !dx.precise !20
  %3999 = call float @dx.op.unary.f32(i32 21, float %3996), !dx.precise !20
  %4000 = call float @dx.op.unary.f32(i32 21, float %3997), !dx.precise !20
  %4001 = fmul float %3998, 0x4032DA0000000000
  %4002 = fmul float %3999, 0x4032DA0000000000
  %4003 = fmul float %4000, 0x4032DA0000000000
  %4004 = fadd float %4001, 8.359375e-01
  %4005 = fadd float %4002, 8.359375e-01
  %4006 = fadd float %4003, 8.359375e-01
  %4007 = fmul float %3998, 1.868750e+01
  %4008 = fmul float %3999, 1.868750e+01
  %4009 = fmul float %4000, 1.868750e+01
  %4010 = fadd float %4007, 1.000000e+00
  %4011 = fadd float %4008, 1.000000e+00
  %4012 = fadd float %4009, 1.000000e+00
  %4013 = fdiv float %4004, %4010
  %4014 = fdiv float %4005, %4011
  %4015 = fdiv float %4006, %4012
  %4016 = call float @dx.op.unary.f32(i32 23, float %4013), !dx.precise !20
  %4017 = call float @dx.op.unary.f32(i32 23, float %4014), !dx.precise !20
  %4018 = call float @dx.op.unary.f32(i32 23, float %4015), !dx.precise !20
  %4019 = fmul float %4016, 7.884375e+01
  %4020 = fmul float %4017, 7.884375e+01
  %4021 = fmul float %4018, 7.884375e+01
  %4022 = call float @dx.op.unary.f32(i32 21, float %4019), !dx.precise !20
  %4023 = call float @dx.op.unary.f32(i32 21, float %4020), !dx.precise !20
  %4024 = call float @dx.op.unary.f32(i32 21, float %4021), !dx.precise !20
  %4025 = fmul float %4022, 5.000000e-01
  %4026 = call float @dx.op.tertiary.f32(i32 46, float 5.000000e-01, float %4023, float %4025), !dx.precise !20
  %4027 = call float @dx.op.tertiary.f32(i32 46, float 0.000000e+00, float %4024, float %4026), !dx.precise !20
  %4028 = fmul float %4022, 0x3FF9D20000000000
  %4029 = call float @dx.op.tertiary.f32(i32 46, float 0xC00A968000000000, float %4023, float %4028), !dx.precise !20
  %4030 = call float @dx.op.tertiary.f32(i32 46, float 0x3FFB5B0000000000, float %4024, float %4029), !dx.precise !20
  %4031 = fmul float %4022, 0x4011834000000000
  %4032 = call float @dx.op.tertiary.f32(i32 46, float 0xC010FB8000000000, float %4023, float %4031), !dx.precise !20
  %4033 = call float @dx.op.tertiary.f32(i32 46, float 0xBFC0F80000000000, float %4024, float %4032), !dx.precise !20
  %4034 = call float @dx.op.dot3.f32(i32 55, float %3948, float %3949, float %3950, float 0x3FD16C3200000000, float 0x3FE59213E0000000, float 0x3FAB7D3140000000), !dx.precise !20
  %4035 = call float @dx.op.binary.f32(i32 35, float 0x3E45798EE0000000, float %4034), !dx.precise !20
  %4036 = fdiv float %4035, 0x4013333340000000
  %4037 = call float @dx.op.unary.f32(i32 23, float %4036), !dx.precise !20
  %4038 = fsub float %67, %66
  %4039 = fsub float %4037, %66
  %4040 = fdiv float %4039, %4038
  %4041 = call float @dx.op.unary.f32(i32 7, float %4040), !dx.precise !20
  %4042 = fmul float %4041, 2.000000e+00
  %4043 = fsub float 3.000000e+00, %4042
  %4044 = fmul float %4041, %4043
  %4045 = fmul float %4041, %4044
  %4046 = fsub float %72, %71
  %4047 = fsub float %4037, %71
  %4048 = fdiv float %4047, %4046
  %4049 = call float @dx.op.unary.f32(i32 7, float %4048), !dx.precise !20
  %4050 = fmul float %4049, 2.000000e+00
  %4051 = fsub float 3.000000e+00, %4050
  %4052 = fmul float %4049, %4051
  %4053 = fmul float %4049, %4052
  %4054 = fsub float 1.000000e+00, %4053
  %4055 = fmul float %4045, %4054
  %4056 = fmul float %75, 0x3FD32E4120000000
  %4057 = fmul float %4030, %4030
  %4058 = fmul float %4033, %4033
  %4059 = fadd float %4057, %4058
  %4060 = call float @dx.op.unary.f32(i32 24, float %4059), !dx.precise !20
  %4061 = call float @dx.op.binary.f32(i32 35, float %4027, float %4056), !dx.precise !20
  %4062 = call float @dx.op.binary.f32(i32 35, float %4061, float 0x3F1A36E2E0000000), !dx.precise !20
  %4063 = fdiv float %4060, %4062
  %4064 = fsub float %62, %61
  %4065 = fsub float %4063, %61
  %4066 = fdiv float %4065, %4064
  %4067 = call float @dx.op.unary.f32(i32 7, float %4066), !dx.precise !20
  %4068 = fmul float %4067, 2.000000e+00
  %4069 = fsub float 3.000000e+00, %4068
  %4070 = fmul float %4067, %4069
  %4071 = fmul float %4067, %4070
  %4072 = fsub float 1.000000e+00, %4071
  %4073 = fmul float %57, %4055
  %4074 = fmul float %4073, %4072
  %4075 = fadd float %4074, 1.000000e+00
  %4076 = fmul float %4030, %4075
  %4077 = fmul float %4033, %4075
  %4078 = call float @dx.op.tertiary.f32(i32 46, float 0x3F81A19D60000000, float %4076, float %4027), !dx.precise !20
  %4079 = call float @dx.op.tertiary.f32(i32 46, float 0x3FBC6C7000000000, float %4077, float %4078), !dx.precise !20
  %4080 = call float @dx.op.tertiary.f32(i32 46, float 0xBF81A19D60000000, float %4076, float %4027), !dx.precise !20
  %4081 = call float @dx.op.tertiary.f32(i32 46, float 0xBFBC6C7000000000, float %4077, float %4080), !dx.precise !20
  %4082 = call float @dx.op.tertiary.f32(i32 46, float 0x3FE1EBC6E0000000, float %4076, float %4027), !dx.precise !20
  %4083 = call float @dx.op.tertiary.f32(i32 46, float 0xBFD48527E0000000, float %4077, float %4082), !dx.precise !20
  %4084 = call float @dx.op.unary.f32(i32 7, float %4079), !dx.precise !20
  %4085 = call float @dx.op.unary.f32(i32 7, float %4081), !dx.precise !20
  %4086 = call float @dx.op.unary.f32(i32 7, float %4083), !dx.precise !20
  %4087 = call float @dx.op.unary.f32(i32 23, float %4084), !dx.precise !20
  %4088 = call float @dx.op.unary.f32(i32 23, float %4085), !dx.precise !20
  %4089 = call float @dx.op.unary.f32(i32 23, float %4086), !dx.precise !20
  %4090 = fmul float %4087, 0x3F89F9B580000000
  %4091 = fmul float %4088, 0x3F89F9B580000000
  %4092 = fmul float %4089, 0x3F89F9B580000000
  %4093 = call float @dx.op.unary.f32(i32 21, float %4090), !dx.precise !20
  %4094 = call float @dx.op.unary.f32(i32 21, float %4091), !dx.precise !20
  %4095 = call float @dx.op.unary.f32(i32 21, float %4092), !dx.precise !20
  %4096 = fadd float %4093, -8.359375e-01
  %4097 = fadd float %4094, -8.359375e-01
  %4098 = fadd float %4095, -8.359375e-01
  %4099 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %4096), !dx.precise !20
  %4100 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %4097), !dx.precise !20
  %4101 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %4098), !dx.precise !20
  %4102 = fmul float %4093, 1.868750e+01
  %4103 = fmul float %4094, 1.868750e+01
  %4104 = fmul float %4095, 1.868750e+01
  %4105 = fsub float 0x4032DA0000000000, %4102
  %4106 = fsub float 0x4032DA0000000000, %4103
  %4107 = fsub float 0x4032DA0000000000, %4104
  %4108 = fdiv float %4099, %4105
  %4109 = fdiv float %4100, %4106
  %4110 = fdiv float %4101, %4107
  %4111 = call float @dx.op.unary.f32(i32 23, float %4108), !dx.precise !20
  %4112 = call float @dx.op.unary.f32(i32 23, float %4109), !dx.precise !20
  %4113 = call float @dx.op.unary.f32(i32 23, float %4110), !dx.precise !20
  %4114 = fmul float %4111, 0x40191C0D60000000
  %4115 = fmul float %4112, 0x40191C0D60000000
  %4116 = fmul float %4113, 0x40191C0D60000000
  %4117 = call float @dx.op.unary.f32(i32 21, float %4114), !dx.precise !20
  %4118 = call float @dx.op.unary.f32(i32 21, float %4115), !dx.precise !20
  %4119 = call float @dx.op.unary.f32(i32 21, float %4116), !dx.precise !20
  %4120 = fmul float %4117, 1.000000e+04
  %4121 = fmul float %4118, 1.000000e+04
  %4122 = fmul float %4119, 1.000000e+04
  %4123 = fmul float %4120, 0x400B7E2BA0000000
  %4124 = call float @dx.op.tertiary.f32(i32 46, float 0xC0040D36C0000000, float %4121, float %4123), !dx.precise !20
  %4125 = call float @dx.op.tertiary.f32(i32 46, float 0x3FB1E163C0000000, float %4122, float %4124), !dx.precise !20
  %4126 = fmul float %4120, 0xBFE9529260000000
  %4127 = call float @dx.op.tertiary.f32(i32 46, float 0x3FFFBCD3E0000000, float %4121, float %4126), !dx.precise !20
  %4128 = call float @dx.op.tertiary.f32(i32 46, float 0xBFC89C5520000000, float %4122, float %4127), !dx.precise !20
  %4129 = fmul float %4120, 0xBF9A929C40000000
  %4130 = call float @dx.op.tertiary.f32(i32 46, float 0xBFB95268C0000000, float %4121, float %4129), !dx.precise !20
  %4131 = call float @dx.op.tertiary.f32(i32 46, float 0x3FF1FF7100000000, float %4122, float %4130), !dx.precise !20
  %4132 = fmul float %4125, 0x3FE461F5E0000000
  %4133 = call float @dx.op.tertiary.f32(i32 46, float 0x3FC282CE80000000, float %4128, float %4132), !dx.precise !20
  %4134 = call float @dx.op.tertiary.f32(i32 46, float 0x3FC59DE440000000, float %4131, float %4133), !dx.precise !20
  %4135 = fmul float %4125, 0x3FD0D01480000000
  %4136 = call float @dx.op.tertiary.f32(i32 46, float 0x3FE5B22900000000, float %4128, float %4135), !dx.precise !20
  %4137 = call float @dx.op.tertiary.f32(i32 46, float 0x3FAE5CCB60000000, float %4131, float %4136), !dx.precise !20
  %4138 = fmul float %4125, 0.000000e+00
  %4139 = call float @dx.op.tertiary.f32(i32 46, float 0x3F9CBF1680000000, float %4128, float %4138), !dx.precise !20
  %4140 = call float @dx.op.tertiary.f32(i32 46, float 0x3FF0F9CB80000000, float %4131, float %4139), !dx.precise !20
  %4141 = fmul float %4134, 0x3FFA41A1C0000000
  %4142 = call float @dx.op.tertiary.f32(i32 46, float 0xBFD4C993C0000000, float %4137, float %4141), !dx.precise !20
  %4143 = call float @dx.op.tertiary.f32(i32 46, float 0xBFCE432A20000000, float %4140, float %4142), !dx.precise !20
  %4144 = fmul float %4134, 0xBFE53CB9E0000000
  %4145 = call float @dx.op.tertiary.f32(i32 46, float 0x3FF9D86600000000, float %4137, float %4144), !dx.precise !20
  %4146 = call float @dx.op.tertiary.f32(i32 46, float 0x3F91289380000000, float %4140, float %4145), !dx.precise !20
  %4147 = fmul float %4134, 0x3F8801A600000000
  %4148 = call float @dx.op.tertiary.f32(i32 46, float 0xBF80F76F00000000, float %4137, float %4147), !dx.precise !20
  %4149 = call float @dx.op.tertiary.f32(i32 46, float 0x3FEFA0EE40000000, float %4140, float %4148), !dx.precise !20
  %4150 = fdiv float %4143, 0x4000AAAAA0000000
  %4151 = fdiv float %4146, 0x4000AAAAA0000000
  %4152 = fdiv float %4149, 0x4000AAAAA0000000
  br label %4153
; <label>:4153
  %4154 = phi float [ %4150, %3952 ], [ %3948, %3947 ]
  %4155 = phi float [ %4151, %3952 ], [ %3949, %3947 ]
  %4156 = phi float [ %4152, %3952 ], [ %3950, %3947 ]
  %4157 = fdiv float %4154, 4.800000e+01
  %4158 = fdiv float %4155, 4.800000e+01
  %4159 = fdiv float %4156, 4.800000e+01
  %4160 = fmul float %4157, 0x3FE532D320000000
  %4161 = call float @dx.op.tertiary.f32(i32 46, float 0x3FC1270CC0000000, float %4158, float %4160), !dx.precise !20
  %4162 = call float @dx.op.tertiary.f32(i32 46, float 0x3FC3FDF540000000, float %4159, float %4161), !dx.precise !20
  %4163 = fmul float %4157, 0x3FD16C3200000000
  %4164 = call float @dx.op.tertiary.f32(i32 46, float 0x3FE59213E0000000, float %4158, float %4163), !dx.precise !20
  %4165 = call float @dx.op.tertiary.f32(i32 46, float 0x3FAB7D3140000000, float %4159, float %4164), !dx.precise !20
  %4166 = fmul float %4157, 0xBF76D571A0000000
  %4167 = call float @dx.op.tertiary.f32(i32 46, float 0x3F70A1FCE0000000, float %4158, float %4166), !dx.precise !20
  %4168 = call float @dx.op.tertiary.f32(i32 46, float 0x3FF02A5960000000, float %4159, float %4167), !dx.precise !20
  %4169 = fadd float %4162, %4165
  %4170 = fadd float %4169, %4168
  %4171 = fcmp oeq float %4170, 0.000000e+00
  %4172 = select i1 %4171, float 0x3DDB7CDFE0000000, float %4170
  %4173 = fdiv float %4162, %4172
  %4174 = fdiv float %4165, %4172
  %4175 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %4165), !dx.precise !20
  %4176 = call float @dx.op.unary.f32(i32 23, float %4175), !dx.precise !20
  %4177 = fmul float %39, %4176
  %4178 = call float @dx.op.unary.f32(i32 21, float %4177), !dx.precise !20
  %4179 = call float @dx.op.binary.f32(i32 35, float %4174, float 0x3DDB7CDFE0000000), !dx.precise !20
  %4180 = fdiv float 1.000000e+00, %4179
  %4181 = fmul float %4173, %4178
  %4182 = fmul float %4181, %4180
  %4183 = fsub float 1.000000e+00, %4173
  %4184 = fsub float %4183, %4174
  %4185 = fmul float %4184, %4178
  %4186 = fmul float %4185, %4180
  %4187 = fmul float %4182, 0x3FFA41A1C0000000
  %4188 = call float @dx.op.tertiary.f32(i32 46, float 0xBFD4C993C0000000, float %4178, float %4187), !dx.precise !20
  %4189 = call float @dx.op.tertiary.f32(i32 46, float 0xBFCE432A20000000, float %4186, float %4188), !dx.precise !20
  %4190 = fmul float %4182, 0xBFE53CB9E0000000
  %4191 = call float @dx.op.tertiary.f32(i32 46, float 0x3FF9D86600000000, float %4178, float %4190), !dx.precise !20
  %4192 = call float @dx.op.tertiary.f32(i32 46, float 0x3F91289380000000, float %4186, float %4191), !dx.precise !20
  %4193 = fmul float %4182, 0x3F8801A600000000
  %4194 = call float @dx.op.tertiary.f32(i32 46, float 0xBF80F76F00000000, float %4178, float %4193), !dx.precise !20
  %4195 = call float @dx.op.tertiary.f32(i32 46, float 0x3FEFA0EE40000000, float %4186, float %4194), !dx.precise !20
  %4196 = call float @dx.op.dot3.f32(i32 55, float %4189, float %4192, float %4195, float 0x3FD16C3200000000, float 0x3FE59213E0000000, float 0x3FAB7D3140000000), !dx.precise !20
  %4197 = fsub float %4189, %4196
  %4198 = fsub float %4192, %4196
  %4199 = fsub float %4195, %4196
  %4200 = fmul float %42, %4197
  %4201 = fmul float %42, %4198
  %4202 = fmul float %42, %4199
  %4203 = fadd float %4196, %4200
  %4204 = fadd float %4196, %4201
  %4205 = fadd float %4196, %4202
  br label %4819
; <label>:4206
  %4207 = fcmp ogt float %3101, 0.000000e+00
  %4208 = select i1 %4207, float %3101, float 0x3F10000000000000
  %4209 = call float @dx.op.unary.f32(i32 23, float %4208), !dx.precise !20
  %4210 = fmul float %4209, 0x3FD3441360000000
  %4211 = fcmp ugt float %4210, 0xC004533280000000
  br i1 %4211, label %4212, label %4276
; <label>:4212
  %4213 = fcmp olt float %4210, 0x4008051280000000
  br i1 %4213, label %4214, label %4272
; <label>:4214
  %4215 = fcmp olt float %4210, 0x3FE5CCBA40000000
  br i1 %4215, label %4216, label %4220
; <label>:4216
  %4217 = fadd float %4210, 0x4004533280000000
  %4218 = fmul float %4217, 7.000000e+00
  %4219 = fdiv float %4218, 0x4009C66100000000
  br label %4224
; <label>:4220
  %4221 = fadd float %4210, 0xBFE5CCBA40000000
  %4222 = fmul float %4221, 7.000000e+00
  %4223 = fdiv float %4222, 0x400291E400000000
  br label %4224
; <label>:4224
  %4225 = phi float [ %4219, %4216 ], [ %4223, %4220 ]
  %4226 = fptosi float %4225 to i32
  %4227 = sitofp i32 %4226 to float
  %4228 = fsub float %4225, %4227
  %4229 = icmp eq i32 %4226, 0
  br i1 %4215, label %4230, label %4244
; <label>:4230
  br i1 %4229, label %4258, label %4231
; <label>:4231
  %4232 = icmp eq i32 %4226, 1
  br i1 %4232, label %4258, label %4233
; <label>:4233
  %4234 = icmp eq i32 %4226, 2
  br i1 %4234, label %4258, label %4235
; <label>:4235
  %4236 = icmp eq i32 %4226, 3
  br i1 %4236, label %4258, label %4237
; <label>:4237
  %4238 = icmp eq i32 %4226, 4
  br i1 %4238, label %4258, label %4239
; <label>:4239
  %4240 = icmp eq i32 %4226, 5
  %4241 = select i1 %4240, float 0xBFDCAC0840000000, float 0x3F75379FA0000000
  %4242 = select i1 %4240, float 0x3F75379FA0000000, float 0x3FDCDEF440000000
  %4243 = select i1 %4240, float 0x3FDCDEF440000000, float 0x3FED29FAC0000000
  br label %4258
; <label>:4244
  br i1 %4229, label %4258, label %4245
; <label>:4245
  %4246 = icmp eq i32 %4226, 1
  br i1 %4246, label %4258, label %4247
; <label>:4247
  %4248 = icmp eq i32 %4226, 2
  br i1 %4248, label %4258, label %4249
; <label>:4249
  %4250 = icmp eq i32 %4226, 3
  br i1 %4250, label %4258, label %4251
; <label>:4251
  %4252 = icmp eq i32 %4226, 4
  br i1 %4252, label %4258, label %4253
; <label>:4253
  %4254 = icmp eq i32 %4226, 5
  %4255 = select i1 %4254, float 0x3FF99374C0000000, float 0x3FFA58E220000000
  %4256 = select i1 %4254, float 0x3FFA58E220000000, float 0x3FFACB3300000000
  %4257 = select i1 %4254, float 0x3FFACB3300000000, float 0x3FFB018780000000
  br label %4258
; <label>:4258
  %4259 = phi float [ 0xBFFB2EFB20000000, %4230 ], [ 0xBFFB2EFB20000000, %4231 ], [ 0xBFF7A57A80000000, %4233 ], [ 0xBFF3AA64C0000000, %4235 ], [ 0xBFEBAC7100000000, %4237 ], [ 0x3FE07E7940000000, %4244 ], [ 0x3FEB1AFB80000000, %4245 ], [ 0x3FF22C3CA0000000, %4247 ], [ 0x3FF6154CA0000000, %4249 ], [ 0x3FF850B100000000, %4251 ], [ %4241, %4239 ], [ %4255, %4253 ]
  %4260 = phi float [ 0xBFFB2EFB20000000, %4230 ], [ 0xBFF7A57A80000000, %4231 ], [ 0xBFF3AA64C0000000, %4233 ], [ 0xBFEBAC7100000000, %4235 ], [ 0xBFDCAC0840000000, %4237 ], [ 0x3FEB1AFB80000000, %4244 ], [ 0x3FF22C3CA0000000, %4245 ], [ 0x3FF6154CA0000000, %4247 ], [ 0x3FF850B100000000, %4249 ], [ 0x3FF99374C0000000, %4251 ], [ %4242, %4239 ], [ %4256, %4253 ]
  %4261 = phi float [ 0xBFF7A57A80000000, %4230 ], [ 0xBFF3AA64C0000000, %4231 ], [ 0xBFEBAC7100000000, %4233 ], [ 0xBFDCAC0840000000, %4235 ], [ 0x3F75379FA0000000, %4237 ], [ 0x3FF22C3CA0000000, %4244 ], [ 0x3FF6154CA0000000, %4245 ], [ 0x3FF850B100000000, %4247 ], [ 0x3FF99374C0000000, %4249 ], [ 0x3FFA58E220000000, %4251 ], [ %4243, %4239 ], [ %4257, %4253 ]
  %4262 = fmul float %4259, 5.000000e-01
  %4263 = call float @dx.op.tertiary.f32(i32 46, float -1.000000e+00, float %4260, float %4262), !dx.precise !20
  %4264 = call float @dx.op.tertiary.f32(i32 46, float 5.000000e-01, float %4261, float %4263), !dx.precise !20
  %4265 = fsub float -0.000000e+00, %4259
  %4266 = call float @dx.op.tertiary.f32(i32 46, float 1.000000e+00, float %4260, float %4265), !dx.precise !20
  %4267 = call float @dx.op.tertiary.f32(i32 46, float 0.000000e+00, float %4261, float %4266), !dx.precise !20
  %4268 = call float @dx.op.tertiary.f32(i32 46, float 5.000000e-01, float %4260, float %4262), !dx.precise !20
  %4269 = call float @dx.op.tertiary.f32(i32 46, float 0.000000e+00, float %4261, float %4268), !dx.precise !20
  %4270 = fmul float %4228, %4228
  %4271 = call float @dx.op.dot3.f32(i32 55, float %4270, float %4228, float 1.000000e+00, float %4264, float %4267, float %4269), !dx.precise !20
  br label %4276
; <label>:4272
  %4273 = fadd float %4210, 0xC008051280000000
  %4274 = fmul float %4273, 0x3FA47AE140000000
  %4275 = fadd float %4274, 0x3FFAE65D40000000
  br label %4276
; <label>:4276
  %4277 = phi float [ %4271, %4258 ], [ %4275, %4272 ], [ 0xBFFB2EFB20000000, %4206 ]
  %4278 = fmul float %4277, 0x400A934F00000000
  %4279 = call float @dx.op.unary.f32(i32 21, float %4278), !dx.precise !20
  %4280 = fcmp ogt float %3102, 0.000000e+00
  %4281 = select i1 %4280, float %3102, float 0x3F10000000000000
  %4282 = call float @dx.op.unary.f32(i32 23, float %4281), !dx.precise !20
  %4283 = fmul float %4282, 0x3FD3441360000000
  %4284 = fcmp ugt float %4283, 0xC004533280000000
  br i1 %4284, label %4285, label %4349
; <label>:4285
  %4286 = fcmp olt float %4283, 0x4008051280000000
  br i1 %4286, label %4287, label %4345
; <label>:4287
  %4288 = fcmp olt float %4283, 0x3FE5CCBA40000000
  br i1 %4288, label %4289, label %4293
; <label>:4289
  %4290 = fadd float %4283, 0x4004533280000000
  %4291 = fmul float %4290, 7.000000e+00
  %4292 = fdiv float %4291, 0x4009C66100000000
  br label %4297
; <label>:4293
  %4294 = fadd float %4283, 0xBFE5CCBA40000000
  %4295 = fmul float %4294, 7.000000e+00
  %4296 = fdiv float %4295, 0x400291E400000000
  br label %4297
; <label>:4297
  %4298 = phi float [ %4292, %4289 ], [ %4296, %4293 ]
  %4299 = fptosi float %4298 to i32
  %4300 = sitofp i32 %4299 to float
  %4301 = fsub float %4298, %4300
  %4302 = icmp eq i32 %4299, 0
  br i1 %4288, label %4303, label %4317
; <label>:4303
  br i1 %4302, label %4331, label %4304
; <label>:4304
  %4305 = icmp eq i32 %4299, 1
  br i1 %4305, label %4331, label %4306
; <label>:4306
  %4307 = icmp eq i32 %4299, 2
  br i1 %4307, label %4331, label %4308
; <label>:4308
  %4309 = icmp eq i32 %4299, 3
  br i1 %4309, label %4331, label %4310
; <label>:4310
  %4311 = icmp eq i32 %4299, 4
  br i1 %4311, label %4331, label %4312
; <label>:4312
  %4313 = icmp eq i32 %4299, 5
  %4314 = select i1 %4313, float 0xBFDCAC0840000000, float 0x3F75379FA0000000
  %4315 = select i1 %4313, float 0x3F75379FA0000000, float 0x3FDCDEF440000000
  %4316 = select i1 %4313, float 0x3FDCDEF440000000, float 0x3FED29FAC0000000
  br label %4331
; <label>:4317
  br i1 %4302, label %4331, label %4318
; <label>:4318
  %4319 = icmp eq i32 %4299, 1
  br i1 %4319, label %4331, label %4320
; <label>:4320
  %4321 = icmp eq i32 %4299, 2
  br i1 %4321, label %4331, label %4322
; <label>:4322
  %4323 = icmp eq i32 %4299, 3
  br i1 %4323, label %4331, label %4324
; <label>:4324
  %4325 = icmp eq i32 %4299, 4
  br i1 %4325, label %4331, label %4326
; <label>:4326
  %4327 = icmp eq i32 %4299, 5
  %4328 = select i1 %4327, float 0x3FF99374C0000000, float 0x3FFA58E220000000
  %4329 = select i1 %4327, float 0x3FFA58E220000000, float 0x3FFACB3300000000
  %4330 = select i1 %4327, float 0x3FFACB3300000000, float 0x3FFB018780000000
  br label %4331
; <label>:4331
  %4332 = phi float [ 0xBFFB2EFB20000000, %4303 ], [ 0xBFFB2EFB20000000, %4304 ], [ 0xBFF7A57A80000000, %4306 ], [ 0xBFF3AA64C0000000, %4308 ], [ 0xBFEBAC7100000000, %4310 ], [ 0x3FE07E7940000000, %4317 ], [ 0x3FEB1AFB80000000, %4318 ], [ 0x3FF22C3CA0000000, %4320 ], [ 0x3FF6154CA0000000, %4322 ], [ 0x3FF850B100000000, %4324 ], [ %4314, %4312 ], [ %4328, %4326 ]
  %4333 = phi float [ 0xBFFB2EFB20000000, %4303 ], [ 0xBFF7A57A80000000, %4304 ], [ 0xBFF3AA64C0000000, %4306 ], [ 0xBFEBAC7100000000, %4308 ], [ 0xBFDCAC0840000000, %4310 ], [ 0x3FEB1AFB80000000, %4317 ], [ 0x3FF22C3CA0000000, %4318 ], [ 0x3FF6154CA0000000, %4320 ], [ 0x3FF850B100000000, %4322 ], [ 0x3FF99374C0000000, %4324 ], [ %4315, %4312 ], [ %4329, %4326 ]
  %4334 = phi float [ 0xBFF7A57A80000000, %4303 ], [ 0xBFF3AA64C0000000, %4304 ], [ 0xBFEBAC7100000000, %4306 ], [ 0xBFDCAC0840000000, %4308 ], [ 0x3F75379FA0000000, %4310 ], [ 0x3FF22C3CA0000000, %4317 ], [ 0x3FF6154CA0000000, %4318 ], [ 0x3FF850B100000000, %4320 ], [ 0x3FF99374C0000000, %4322 ], [ 0x3FFA58E220000000, %4324 ], [ %4316, %4312 ], [ %4330, %4326 ]
  %4335 = fmul float %4332, 5.000000e-01
  %4336 = call float @dx.op.tertiary.f32(i32 46, float -1.000000e+00, float %4333, float %4335), !dx.precise !20
  %4337 = call float @dx.op.tertiary.f32(i32 46, float 5.000000e-01, float %4334, float %4336), !dx.precise !20
  %4338 = fsub float -0.000000e+00, %4332
  %4339 = call float @dx.op.tertiary.f32(i32 46, float 1.000000e+00, float %4333, float %4338), !dx.precise !20
  %4340 = call float @dx.op.tertiary.f32(i32 46, float 0.000000e+00, float %4334, float %4339), !dx.precise !20
  %4341 = call float @dx.op.tertiary.f32(i32 46, float 5.000000e-01, float %4333, float %4335), !dx.precise !20
  %4342 = call float @dx.op.tertiary.f32(i32 46, float 0.000000e+00, float %4334, float %4341), !dx.precise !20
  %4343 = fmul float %4301, %4301
  %4344 = call float @dx.op.dot3.f32(i32 55, float %4343, float %4301, float 1.000000e+00, float %4337, float %4340, float %4342), !dx.precise !20
  br label %4349
; <label>:4345
  %4346 = fadd float %4283, 0xC008051280000000
  %4347 = fmul float %4346, 0x3FA47AE140000000
  %4348 = fadd float %4347, 0x3FFAE65D40000000
  br label %4349
; <label>:4349
  %4350 = phi float [ %4344, %4331 ], [ %4348, %4345 ], [ 0xBFFB2EFB20000000, %4276 ]
  %4351 = fmul float %4350, 0x400A934F00000000
  %4352 = call float @dx.op.unary.f32(i32 21, float %4351), !dx.precise !20
  %4353 = fcmp ogt float %3103, 0.000000e+00
  %4354 = select i1 %4353, float %3103, float 0x3F10000000000000
  %4355 = call float @dx.op.unary.f32(i32 23, float %4354), !dx.precise !20
  %4356 = fmul float %4355, 0x3FD3441360000000
  %4357 = fcmp ugt float %4356, 0xC004533280000000
  br i1 %4357, label %4358, label %4422
; <label>:4358
  %4359 = fcmp olt float %4356, 0x4008051280000000
  br i1 %4359, label %4360, label %4418
; <label>:4360
  %4361 = fcmp olt float %4356, 0x3FE5CCBA40000000
  br i1 %4361, label %4362, label %4366
; <label>:4362
  %4363 = fadd float %4356, 0x4004533280000000
  %4364 = fmul float %4363, 7.000000e+00
  %4365 = fdiv float %4364, 0x4009C66100000000
  br label %4370
; <label>:4366
  %4367 = fadd float %4356, 0xBFE5CCBA40000000
  %4368 = fmul float %4367, 7.000000e+00
  %4369 = fdiv float %4368, 0x400291E400000000
  br label %4370
; <label>:4370
  %4371 = phi float [ %4365, %4362 ], [ %4369, %4366 ]
  %4372 = fptosi float %4371 to i32
  %4373 = sitofp i32 %4372 to float
  %4374 = fsub float %4371, %4373
  %4375 = icmp eq i32 %4372, 0
  br i1 %4361, label %4376, label %4390
; <label>:4376
  br i1 %4375, label %4404, label %4377
; <label>:4377
  %4378 = icmp eq i32 %4372, 1
  br i1 %4378, label %4404, label %4379
; <label>:4379
  %4380 = icmp eq i32 %4372, 2
  br i1 %4380, label %4404, label %4381
; <label>:4381
  %4382 = icmp eq i32 %4372, 3
  br i1 %4382, label %4404, label %4383
; <label>:4383
  %4384 = icmp eq i32 %4372, 4
  br i1 %4384, label %4404, label %4385
; <label>:4385
  %4386 = icmp eq i32 %4372, 5
  %4387 = select i1 %4386, float 0xBFDCAC0840000000, float 0x3F75379FA0000000
  %4388 = select i1 %4386, float 0x3F75379FA0000000, float 0x3FDCDEF440000000
  %4389 = select i1 %4386, float 0x3FDCDEF440000000, float 0x3FED29FAC0000000
  br label %4404
; <label>:4390
  br i1 %4375, label %4404, label %4391
; <label>:4391
  %4392 = icmp eq i32 %4372, 1
  br i1 %4392, label %4404, label %4393
; <label>:4393
  %4394 = icmp eq i32 %4372, 2
  br i1 %4394, label %4404, label %4395
; <label>:4395
  %4396 = icmp eq i32 %4372, 3
  br i1 %4396, label %4404, label %4397
; <label>:4397
  %4398 = icmp eq i32 %4372, 4
  br i1 %4398, label %4404, label %4399
; <label>:4399
  %4400 = icmp eq i32 %4372, 5
  %4401 = select i1 %4400, float 0x3FF99374C0000000, float 0x3FFA58E220000000
  %4402 = select i1 %4400, float 0x3FFA58E220000000, float 0x3FFACB3300000000
  %4403 = select i1 %4400, float 0x3FFACB3300000000, float 0x3FFB018780000000
  br label %4404
; <label>:4404
  %4405 = phi float [ 0xBFFB2EFB20000000, %4376 ], [ 0xBFFB2EFB20000000, %4377 ], [ 0xBFF7A57A80000000, %4379 ], [ 0xBFF3AA64C0000000, %4381 ], [ 0xBFEBAC7100000000, %4383 ], [ 0x3FE07E7940000000, %4390 ], [ 0x3FEB1AFB80000000, %4391 ], [ 0x3FF22C3CA0000000, %4393 ], [ 0x3FF6154CA0000000, %4395 ], [ 0x3FF850B100000000, %4397 ], [ %4387, %4385 ], [ %4401, %4399 ]
  %4406 = phi float [ 0xBFFB2EFB20000000, %4376 ], [ 0xBFF7A57A80000000, %4377 ], [ 0xBFF3AA64C0000000, %4379 ], [ 0xBFEBAC7100000000, %4381 ], [ 0xBFDCAC0840000000, %4383 ], [ 0x3FEB1AFB80000000, %4390 ], [ 0x3FF22C3CA0000000, %4391 ], [ 0x3FF6154CA0000000, %4393 ], [ 0x3FF850B100000000, %4395 ], [ 0x3FF99374C0000000, %4397 ], [ %4388, %4385 ], [ %4402, %4399 ]
  %4407 = phi float [ 0xBFF7A57A80000000, %4376 ], [ 0xBFF3AA64C0000000, %4377 ], [ 0xBFEBAC7100000000, %4379 ], [ 0xBFDCAC0840000000, %4381 ], [ 0x3F75379FA0000000, %4383 ], [ 0x3FF22C3CA0000000, %4390 ], [ 0x3FF6154CA0000000, %4391 ], [ 0x3FF850B100000000, %4393 ], [ 0x3FF99374C0000000, %4395 ], [ 0x3FFA58E220000000, %4397 ], [ %4389, %4385 ], [ %4403, %4399 ]
  %4408 = fmul float %4405, 5.000000e-01
  %4409 = call float @dx.op.tertiary.f32(i32 46, float -1.000000e+00, float %4406, float %4408), !dx.precise !20
  %4410 = call float @dx.op.tertiary.f32(i32 46, float 5.000000e-01, float %4407, float %4409), !dx.precise !20
  %4411 = fsub float -0.000000e+00, %4405
  %4412 = call float @dx.op.tertiary.f32(i32 46, float 1.000000e+00, float %4406, float %4411), !dx.precise !20
  %4413 = call float @dx.op.tertiary.f32(i32 46, float 0.000000e+00, float %4407, float %4412), !dx.precise !20
  %4414 = call float @dx.op.tertiary.f32(i32 46, float 5.000000e-01, float %4406, float %4408), !dx.precise !20
  %4415 = call float @dx.op.tertiary.f32(i32 46, float 0.000000e+00, float %4407, float %4414), !dx.precise !20
  %4416 = fmul float %4374, %4374
  %4417 = call float @dx.op.dot3.f32(i32 55, float %4416, float %4374, float 1.000000e+00, float %4410, float %4413, float %4415), !dx.precise !20
  br label %4422
; <label>:4418
  %4419 = fadd float %4356, 0xC008051280000000
  %4420 = fmul float %4419, 0x3FA47AE140000000
  %4421 = fadd float %4420, 0x3FFAE65D40000000
  br label %4422
; <label>:4422
  %4423 = phi float [ %4417, %4404 ], [ %4421, %4418 ], [ 0xBFFB2EFB20000000, %4349 ]
  %4424 = fmul float %4423, 0x400A934F00000000
  %4425 = call float @dx.op.unary.f32(i32 21, float %4424), !dx.precise !20
  br i1 %45, label %4426, label %4518
; <label>:4426
  %4427 = call float @dx.op.dot3.f32(i32 55, float %3101, float %3102, float %3103, float 0x3FD16C3200000000, float 0x3FE59213E0000000, float 0x3FAB7D3140000000), !dx.precise !20
  %4428 = fcmp ogt float %4427, 0.000000e+00
  %4429 = select i1 %4428, float %4427, float 0x3F10000000000000
  %4430 = call float @dx.op.unary.f32(i32 23, float %4429), !dx.precise !20
  %4431 = fmul float %4430, 0x3FD3441360000000
  %4432 = fcmp ugt float %4431, 0xC004533280000000
  br i1 %4432, label %4433, label %4497
; <label>:4433
  %4434 = fcmp olt float %4431, 0x4008051280000000
  br i1 %4434, label %4435, label %4493
; <label>:4435
  %4436 = fcmp olt float %4431, 0x3FE5CCBA40000000
  br i1 %4436, label %4437, label %4441
; <label>:4437
  %4438 = fadd float %4431, 0x4004533280000000
  %4439 = fmul float %4438, 7.000000e+00
  %4440 = fdiv float %4439, 0x4009C66100000000
  br label %4445
; <label>:4441
  %4442 = fadd float %4431, 0xBFE5CCBA40000000
  %4443 = fmul float %4442, 7.000000e+00
  %4444 = fdiv float %4443, 0x400291E400000000
  br label %4445
; <label>:4445
  %4446 = phi float [ %4440, %4437 ], [ %4444, %4441 ]
  %4447 = fptosi float %4446 to i32
  %4448 = sitofp i32 %4447 to float
  %4449 = fsub float %4446, %4448
  %4450 = icmp eq i32 %4447, 0
  br i1 %4436, label %4451, label %4465
; <label>:4451
  br i1 %4450, label %4479, label %4452
; <label>:4452
  %4453 = icmp eq i32 %4447, 1
  br i1 %4453, label %4479, label %4454
; <label>:4454
  %4455 = icmp eq i32 %4447, 2
  br i1 %4455, label %4479, label %4456
; <label>:4456
  %4457 = icmp eq i32 %4447, 3
  br i1 %4457, label %4479, label %4458
; <label>:4458
  %4459 = icmp eq i32 %4447, 4
  br i1 %4459, label %4479, label %4460
; <label>:4460
  %4461 = icmp eq i32 %4447, 5
  %4462 = select i1 %4461, float 0xBFDCAC0840000000, float 0x3F75379FA0000000
  %4463 = select i1 %4461, float 0x3F75379FA0000000, float 0x3FDCDEF440000000
  %4464 = select i1 %4461, float 0x3FDCDEF440000000, float 0x3FED29FAC0000000
  br label %4479
; <label>:4465
  br i1 %4450, label %4479, label %4466
; <label>:4466
  %4467 = icmp eq i32 %4447, 1
  br i1 %4467, label %4479, label %4468
; <label>:4468
  %4469 = icmp eq i32 %4447, 2
  br i1 %4469, label %4479, label %4470
; <label>:4470
  %4471 = icmp eq i32 %4447, 3
  br i1 %4471, label %4479, label %4472
; <label>:4472
  %4473 = icmp eq i32 %4447, 4
  br i1 %4473, label %4479, label %4474
; <label>:4474
  %4475 = icmp eq i32 %4447, 5
  %4476 = select i1 %4475, float 0x3FF99374C0000000, float 0x3FFA58E220000000
  %4477 = select i1 %4475, float 0x3FFA58E220000000, float 0x3FFACB3300000000
  %4478 = select i1 %4475, float 0x3FFACB3300000000, float 0x3FFB018780000000
  br label %4479
; <label>:4479
  %4480 = phi float [ 0xBFFB2EFB20000000, %4451 ], [ 0xBFFB2EFB20000000, %4452 ], [ 0xBFF7A57A80000000, %4454 ], [ 0xBFF3AA64C0000000, %4456 ], [ 0xBFEBAC7100000000, %4458 ], [ 0x3FE07E7940000000, %4465 ], [ 0x3FEB1AFB80000000, %4466 ], [ 0x3FF22C3CA0000000, %4468 ], [ 0x3FF6154CA0000000, %4470 ], [ 0x3FF850B100000000, %4472 ], [ %4462, %4460 ], [ %4476, %4474 ]
  %4481 = phi float [ 0xBFFB2EFB20000000, %4451 ], [ 0xBFF7A57A80000000, %4452 ], [ 0xBFF3AA64C0000000, %4454 ], [ 0xBFEBAC7100000000, %4456 ], [ 0xBFDCAC0840000000, %4458 ], [ 0x3FEB1AFB80000000, %4465 ], [ 0x3FF22C3CA0000000, %4466 ], [ 0x3FF6154CA0000000, %4468 ], [ 0x3FF850B100000000, %4470 ], [ 0x3FF99374C0000000, %4472 ], [ %4463, %4460 ], [ %4477, %4474 ]
  %4482 = phi float [ 0xBFF7A57A80000000, %4451 ], [ 0xBFF3AA64C0000000, %4452 ], [ 0xBFEBAC7100000000, %4454 ], [ 0xBFDCAC0840000000, %4456 ], [ 0x3F75379FA0000000, %4458 ], [ 0x3FF22C3CA0000000, %4465 ], [ 0x3FF6154CA0000000, %4466 ], [ 0x3FF850B100000000, %4468 ], [ 0x3FF99374C0000000, %4470 ], [ 0x3FFA58E220000000, %4472 ], [ %4464, %4460 ], [ %4478, %4474 ]
  %4483 = fmul float %4480, 5.000000e-01
  %4484 = call float @dx.op.tertiary.f32(i32 46, float -1.000000e+00, float %4481, float %4483), !dx.precise !20
  %4485 = call float @dx.op.tertiary.f32(i32 46, float 5.000000e-01, float %4482, float %4484), !dx.precise !20
  %4486 = fsub float -0.000000e+00, %4480
  %4487 = call float @dx.op.tertiary.f32(i32 46, float 1.000000e+00, float %4481, float %4486), !dx.precise !20
  %4488 = call float @dx.op.tertiary.f32(i32 46, float 0.000000e+00, float %4482, float %4487), !dx.precise !20
  %4489 = call float @dx.op.tertiary.f32(i32 46, float 5.000000e-01, float %4481, float %4483), !dx.precise !20
  %4490 = call float @dx.op.tertiary.f32(i32 46, float 0.000000e+00, float %4482, float %4489), !dx.precise !20
  %4491 = fmul float %4449, %4449
  %4492 = call float @dx.op.dot3.f32(i32 55, float %4491, float %4449, float 1.000000e+00, float %4485, float %4488, float %4490), !dx.precise !20
  br label %4497
; <label>:4493
  %4494 = fadd float %4431, 0xC008051280000000
  %4495 = fmul float %4494, 0x3FA47AE140000000
  %4496 = fadd float %4495, 0x3FFAE65D40000000
  br label %4497
; <label>:4497
  %4498 = phi float [ %4492, %4479 ], [ %4496, %4493 ], [ 0xBFFB2EFB20000000, %4426 ]
  %4499 = fmul float %4498, 0x400A934F00000000
  %4500 = call float @dx.op.unary.f32(i32 21, float %4499), !dx.precise !20
  %4501 = call float @dx.op.binary.f32(i32 35, float %4427, float 0x3E45798EE0000000), !dx.precise !20
  %4502 = fdiv float %4500, %4501
  %4503 = fmul float %3101, %4502
  %4504 = fmul float %3102, %4502
  %4505 = fmul float %3103, %4502
  %4506 = fsub float %4503, %4279
  %4507 = fsub float %4504, %4352
  %4508 = fsub float %4505, %4425
  %4509 = fmul float %48, %4506
  %4510 = fmul float %48, %4507
  %4511 = fmul float %48, %4508
  %4512 = fadd float %4279, %4509
  %4513 = fadd float %4352, %4510
  %4514 = fadd float %4425, %4511
  %4515 = call float @dx.op.binary.f32(i32 35, float 0x3F947AE140000000, float %4512), !dx.precise !20
  %4516 = call float @dx.op.binary.f32(i32 35, float 0x3F947AE140000000, float %4513), !dx.precise !20
  %4517 = call float @dx.op.binary.f32(i32 35, float 0x3F947AE140000000, float %4514), !dx.precise !20
  br label %4518
; <label>:4518
  %4519 = phi float [ %4515, %4497 ], [ %4279, %4422 ]
  %4520 = phi float [ %4516, %4497 ], [ %4352, %4422 ]
  %4521 = phi float [ %4517, %4497 ], [ %4425, %4422 ]
  %4522 = fcmp ogt float %57, 0.000000e+00
  br i1 %4522, label %4523, label %4724
; <label>:4523
  %4524 = fmul float %4519, 0x3FE532D320000000
  %4525 = call float @dx.op.tertiary.f32(i32 46, float 0x3FC1270CC0000000, float %4520, float %4524), !dx.precise !20
  %4526 = call float @dx.op.tertiary.f32(i32 46, float 0x3FC3FDF540000000, float %4521, float %4525), !dx.precise !20
  %4527 = fmul float %4519, 0x3FD16C3200000000
  %4528 = call float @dx.op.tertiary.f32(i32 46, float 0x3FE59213E0000000, float %4520, float %4527), !dx.precise !20
  %4529 = call float @dx.op.tertiary.f32(i32 46, float 0x3FAB7D3140000000, float %4521, float %4528), !dx.precise !20
  %4530 = fmul float %4519, 0xBF76D571A0000000
  %4531 = call float @dx.op.tertiary.f32(i32 46, float 0x3F70A1FCE0000000, float %4520, float %4530), !dx.precise !20
  %4532 = call float @dx.op.tertiary.f32(i32 46, float 0x3FF02A5960000000, float %4521, float %4531), !dx.precise !20
  %4533 = fmul float %4526, 0x3FFB776740000000
  %4534 = call float @dx.op.tertiary.f32(i32 46, float 0xBFD6C34F60000000, float %4529, float %4533), !dx.precise !20
  %4535 = call float @dx.op.tertiary.f32(i32 46, float 0xBFD0372740000000, float %4532, float %4534), !dx.precise !20
  %4536 = fmul float %4526, 0xBFE5557A60000000
  %4537 = call float @dx.op.tertiary.f32(i32 46, float 0x3FF9DD1B60000000, float %4529, float %4536), !dx.precise !20
  %4538 = call float @dx.op.tertiary.f32(i32 46, float 0x3F9025A140000000, float %4532, float %4537), !dx.precise !20
  %4539 = fmul float %4526, 0x3F92102EC0000000
  %4540 = call float @dx.op.tertiary.f32(i32 46, float 0xBFA5E607A0000000, float %4529, float %4539), !dx.precise !20
  %4541 = call float @dx.op.tertiary.f32(i32 46, float 0x3FEE25B580000000, float %4532, float %4540), !dx.precise !20
  %4542 = fmul float %4535, 0x3FDA600000000000
  %4543 = call float @dx.op.tertiary.f32(i32 46, float 0x3FE0C40000000000, float %4538, float %4542), !dx.precise !20
  %4544 = call float @dx.op.tertiary.f32(i32 46, float 0x3FB0600000000000, float %4541, float %4543), !dx.precise !20
  %4545 = fmul float %4535, 0x3FC5580000000000
  %4546 = call float @dx.op.tertiary.f32(i32 46, float 0x3FE70E0000000000, float %4538, float %4545), !dx.precise !20
  %4547 = call float @dx.op.tertiary.f32(i32 46, float 0x3FBCE00000000000, float %4541, float %4546), !dx.precise !20
  %4548 = fmul float %4535, 0x3F98C00000000000
  %4549 = call float @dx.op.tertiary.f32(i32 46, float 0x3FB3500000000000, float %4538, float %4548), !dx.precise !20
  %4550 = call float @dx.op.tertiary.f32(i32 46, float 0x3FECD00000000000, float %4541, float %4549), !dx.precise !20
  %4551 = fmul float %4544, 0x4000AAAAA0000000
  %4552 = fmul float %4547, 0x4000AAAAA0000000
  %4553 = fmul float %4550, 0x4000AAAAA0000000
  %4554 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %4551), !dx.precise !20
  %4555 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %4552), !dx.precise !20
  %4556 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %4553), !dx.precise !20
  %4557 = call float @dx.op.binary.f32(i32 35, float %4554, float 0.000000e+00), !dx.precise !20
  %4558 = call float @dx.op.binary.f32(i32 35, float %4555, float 0.000000e+00), !dx.precise !20
  %4559 = call float @dx.op.binary.f32(i32 35, float %4556, float 0.000000e+00), !dx.precise !20
  %4560 = fmul float %4557, 0x3F1A36E2E0000000
  %4561 = fmul float %4558, 0x3F1A36E2E0000000
  %4562 = fmul float %4559, 0x3F1A36E2E0000000
  %4563 = call float @dx.op.unary.f32(i32 23, float %4560), !dx.precise !20
  %4564 = call float @dx.op.unary.f32(i32 23, float %4561), !dx.precise !20
  %4565 = call float @dx.op.unary.f32(i32 23, float %4562), !dx.precise !20
  %4566 = fmul float %4563, 0x3FC4640000000000
  %4567 = fmul float %4564, 0x3FC4640000000000
  %4568 = fmul float %4565, 0x3FC4640000000000
  %4569 = call float @dx.op.unary.f32(i32 21, float %4566), !dx.precise !20
  %4570 = call float @dx.op.unary.f32(i32 21, float %4567), !dx.precise !20
  %4571 = call float @dx.op.unary.f32(i32 21, float %4568), !dx.precise !20
  %4572 = fmul float %4569, 0x4032DA0000000000
  %4573 = fmul float %4570, 0x4032DA0000000000
  %4574 = fmul float %4571, 0x4032DA0000000000
  %4575 = fadd float %4572, 8.359375e-01
  %4576 = fadd float %4573, 8.359375e-01
  %4577 = fadd float %4574, 8.359375e-01
  %4578 = fmul float %4569, 1.868750e+01
  %4579 = fmul float %4570, 1.868750e+01
  %4580 = fmul float %4571, 1.868750e+01
  %4581 = fadd float %4578, 1.000000e+00
  %4582 = fadd float %4579, 1.000000e+00
  %4583 = fadd float %4580, 1.000000e+00
  %4584 = fdiv float %4575, %4581
  %4585 = fdiv float %4576, %4582
  %4586 = fdiv float %4577, %4583
  %4587 = call float @dx.op.unary.f32(i32 23, float %4584), !dx.precise !20
  %4588 = call float @dx.op.unary.f32(i32 23, float %4585), !dx.precise !20
  %4589 = call float @dx.op.unary.f32(i32 23, float %4586), !dx.precise !20
  %4590 = fmul float %4587, 7.884375e+01
  %4591 = fmul float %4588, 7.884375e+01
  %4592 = fmul float %4589, 7.884375e+01
  %4593 = call float @dx.op.unary.f32(i32 21, float %4590), !dx.precise !20
  %4594 = call float @dx.op.unary.f32(i32 21, float %4591), !dx.precise !20
  %4595 = call float @dx.op.unary.f32(i32 21, float %4592), !dx.precise !20
  %4596 = fmul float %4593, 5.000000e-01
  %4597 = call float @dx.op.tertiary.f32(i32 46, float 5.000000e-01, float %4594, float %4596), !dx.precise !20
  %4598 = call float @dx.op.tertiary.f32(i32 46, float 0.000000e+00, float %4595, float %4597), !dx.precise !20
  %4599 = fmul float %4593, 0x3FF9D20000000000
  %4600 = call float @dx.op.tertiary.f32(i32 46, float 0xC00A968000000000, float %4594, float %4599), !dx.precise !20
  %4601 = call float @dx.op.tertiary.f32(i32 46, float 0x3FFB5B0000000000, float %4595, float %4600), !dx.precise !20
  %4602 = fmul float %4593, 0x4011834000000000
  %4603 = call float @dx.op.tertiary.f32(i32 46, float 0xC010FB8000000000, float %4594, float %4602), !dx.precise !20
  %4604 = call float @dx.op.tertiary.f32(i32 46, float 0xBFC0F80000000000, float %4595, float %4603), !dx.precise !20
  %4605 = call float @dx.op.dot3.f32(i32 55, float %4519, float %4520, float %4521, float 0x3FD16C3200000000, float 0x3FE59213E0000000, float 0x3FAB7D3140000000), !dx.precise !20
  %4606 = call float @dx.op.binary.f32(i32 35, float 0x3E45798EE0000000, float %4605), !dx.precise !20
  %4607 = fdiv float %4606, 0x4013333340000000
  %4608 = call float @dx.op.unary.f32(i32 23, float %4607), !dx.precise !20
  %4609 = fsub float %67, %66
  %4610 = fsub float %4608, %66
  %4611 = fdiv float %4610, %4609
  %4612 = call float @dx.op.unary.f32(i32 7, float %4611), !dx.precise !20
  %4613 = fmul float %4612, 2.000000e+00
  %4614 = fsub float 3.000000e+00, %4613
  %4615 = fmul float %4612, %4614
  %4616 = fmul float %4612, %4615
  %4617 = fsub float %72, %71
  %4618 = fsub float %4608, %71
  %4619 = fdiv float %4618, %4617
  %4620 = call float @dx.op.unary.f32(i32 7, float %4619), !dx.precise !20
  %4621 = fmul float %4620, 2.000000e+00
  %4622 = fsub float 3.000000e+00, %4621
  %4623 = fmul float %4620, %4622
  %4624 = fmul float %4620, %4623
  %4625 = fsub float 1.000000e+00, %4624
  %4626 = fmul float %4616, %4625
  %4627 = fmul float %75, 0x3FD32E4120000000
  %4628 = fmul float %4601, %4601
  %4629 = fmul float %4604, %4604
  %4630 = fadd float %4628, %4629
  %4631 = call float @dx.op.unary.f32(i32 24, float %4630), !dx.precise !20
  %4632 = call float @dx.op.binary.f32(i32 35, float %4598, float %4627), !dx.precise !20
  %4633 = call float @dx.op.binary.f32(i32 35, float %4632, float 0x3F1A36E2E0000000), !dx.precise !20
  %4634 = fdiv float %4631, %4633
  %4635 = fsub float %62, %61
  %4636 = fsub float %4634, %61
  %4637 = fdiv float %4636, %4635
  %4638 = call float @dx.op.unary.f32(i32 7, float %4637), !dx.precise !20
  %4639 = fmul float %4638, 2.000000e+00
  %4640 = fsub float 3.000000e+00, %4639
  %4641 = fmul float %4638, %4640
  %4642 = fmul float %4638, %4641
  %4643 = fsub float 1.000000e+00, %4642
  %4644 = fmul float %57, %4626
  %4645 = fmul float %4644, %4643
  %4646 = fadd float %4645, 1.000000e+00
  %4647 = fmul float %4601, %4646
  %4648 = fmul float %4604, %4646
  %4649 = call float @dx.op.tertiary.f32(i32 46, float 0x3F81A19D60000000, float %4647, float %4598), !dx.precise !20
  %4650 = call float @dx.op.tertiary.f32(i32 46, float 0x3FBC6C7000000000, float %4648, float %4649), !dx.precise !20
  %4651 = call float @dx.op.tertiary.f32(i32 46, float 0xBF81A19D60000000, float %4647, float %4598), !dx.precise !20
  %4652 = call float @dx.op.tertiary.f32(i32 46, float 0xBFBC6C7000000000, float %4648, float %4651), !dx.precise !20
  %4653 = call float @dx.op.tertiary.f32(i32 46, float 0x3FE1EBC6E0000000, float %4647, float %4598), !dx.precise !20
  %4654 = call float @dx.op.tertiary.f32(i32 46, float 0xBFD48527E0000000, float %4648, float %4653), !dx.precise !20
  %4655 = call float @dx.op.unary.f32(i32 7, float %4650), !dx.precise !20
  %4656 = call float @dx.op.unary.f32(i32 7, float %4652), !dx.precise !20
  %4657 = call float @dx.op.unary.f32(i32 7, float %4654), !dx.precise !20
  %4658 = call float @dx.op.unary.f32(i32 23, float %4655), !dx.precise !20
  %4659 = call float @dx.op.unary.f32(i32 23, float %4656), !dx.precise !20
  %4660 = call float @dx.op.unary.f32(i32 23, float %4657), !dx.precise !20
  %4661 = fmul float %4658, 0x3F89F9B580000000
  %4662 = fmul float %4659, 0x3F89F9B580000000
  %4663 = fmul float %4660, 0x3F89F9B580000000
  %4664 = call float @dx.op.unary.f32(i32 21, float %4661), !dx.precise !20
  %4665 = call float @dx.op.unary.f32(i32 21, float %4662), !dx.precise !20
  %4666 = call float @dx.op.unary.f32(i32 21, float %4663), !dx.precise !20
  %4667 = fadd float %4664, -8.359375e-01
  %4668 = fadd float %4665, -8.359375e-01
  %4669 = fadd float %4666, -8.359375e-01
  %4670 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %4667), !dx.precise !20
  %4671 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %4668), !dx.precise !20
  %4672 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %4669), !dx.precise !20
  %4673 = fmul float %4664, 1.868750e+01
  %4674 = fmul float %4665, 1.868750e+01
  %4675 = fmul float %4666, 1.868750e+01
  %4676 = fsub float 0x4032DA0000000000, %4673
  %4677 = fsub float 0x4032DA0000000000, %4674
  %4678 = fsub float 0x4032DA0000000000, %4675
  %4679 = fdiv float %4670, %4676
  %4680 = fdiv float %4671, %4677
  %4681 = fdiv float %4672, %4678
  %4682 = call float @dx.op.unary.f32(i32 23, float %4679), !dx.precise !20
  %4683 = call float @dx.op.unary.f32(i32 23, float %4680), !dx.precise !20
  %4684 = call float @dx.op.unary.f32(i32 23, float %4681), !dx.precise !20
  %4685 = fmul float %4682, 0x40191C0D60000000
  %4686 = fmul float %4683, 0x40191C0D60000000
  %4687 = fmul float %4684, 0x40191C0D60000000
  %4688 = call float @dx.op.unary.f32(i32 21, float %4685), !dx.precise !20
  %4689 = call float @dx.op.unary.f32(i32 21, float %4686), !dx.precise !20
  %4690 = call float @dx.op.unary.f32(i32 21, float %4687), !dx.precise !20
  %4691 = fmul float %4688, 1.000000e+04
  %4692 = fmul float %4689, 1.000000e+04
  %4693 = fmul float %4690, 1.000000e+04
  %4694 = fmul float %4691, 0x400B7E2BA0000000
  %4695 = call float @dx.op.tertiary.f32(i32 46, float 0xC0040D36C0000000, float %4692, float %4694), !dx.precise !20
  %4696 = call float @dx.op.tertiary.f32(i32 46, float 0x3FB1E163C0000000, float %4693, float %4695), !dx.precise !20
  %4697 = fmul float %4691, 0xBFE9529260000000
  %4698 = call float @dx.op.tertiary.f32(i32 46, float 0x3FFFBCD3E0000000, float %4692, float %4697), !dx.precise !20
  %4699 = call float @dx.op.tertiary.f32(i32 46, float 0xBFC89C5520000000, float %4693, float %4698), !dx.precise !20
  %4700 = fmul float %4691, 0xBF9A929C40000000
  %4701 = call float @dx.op.tertiary.f32(i32 46, float 0xBFB95268C0000000, float %4692, float %4700), !dx.precise !20
  %4702 = call float @dx.op.tertiary.f32(i32 46, float 0x3FF1FF7100000000, float %4693, float %4701), !dx.precise !20
  %4703 = fmul float %4696, 0x3FE461F5E0000000
  %4704 = call float @dx.op.tertiary.f32(i32 46, float 0x3FC282CE80000000, float %4699, float %4703), !dx.precise !20
  %4705 = call float @dx.op.tertiary.f32(i32 46, float 0x3FC59DE440000000, float %4702, float %4704), !dx.precise !20
  %4706 = fmul float %4696, 0x3FD0D01480000000
  %4707 = call float @dx.op.tertiary.f32(i32 46, float 0x3FE5B22900000000, float %4699, float %4706), !dx.precise !20
  %4708 = call float @dx.op.tertiary.f32(i32 46, float 0x3FAE5CCB60000000, float %4702, float %4707), !dx.precise !20
  %4709 = fmul float %4696, 0.000000e+00
  %4710 = call float @dx.op.tertiary.f32(i32 46, float 0x3F9CBF1680000000, float %4699, float %4709), !dx.precise !20
  %4711 = call float @dx.op.tertiary.f32(i32 46, float 0x3FF0F9CB80000000, float %4702, float %4710), !dx.precise !20
  %4712 = fmul float %4705, 0x3FFA41A1C0000000
  %4713 = call float @dx.op.tertiary.f32(i32 46, float 0xBFD4C993C0000000, float %4708, float %4712), !dx.precise !20
  %4714 = call float @dx.op.tertiary.f32(i32 46, float 0xBFCE432A20000000, float %4711, float %4713), !dx.precise !20
  %4715 = fmul float %4705, 0xBFE53CB9E0000000
  %4716 = call float @dx.op.tertiary.f32(i32 46, float 0x3FF9D86600000000, float %4708, float %4715), !dx.precise !20
  %4717 = call float @dx.op.tertiary.f32(i32 46, float 0x3F91289380000000, float %4711, float %4716), !dx.precise !20
  %4718 = fmul float %4705, 0x3F8801A600000000
  %4719 = call float @dx.op.tertiary.f32(i32 46, float 0xBF80F76F00000000, float %4708, float %4718), !dx.precise !20
  %4720 = call float @dx.op.tertiary.f32(i32 46, float 0x3FEFA0EE40000000, float %4711, float %4719), !dx.precise !20
  %4721 = fdiv float %4714, 0x4000AAAAA0000000
  %4722 = fdiv float %4717, 0x4000AAAAA0000000
  %4723 = fdiv float %4720, 0x4000AAAAA0000000
  br label %4724
; <label>:4724
  %4725 = phi float [ %4721, %4523 ], [ %4519, %4518 ]
  %4726 = phi float [ %4722, %4523 ], [ %4520, %4518 ]
  %4727 = phi float [ %4723, %4523 ], [ %4521, %4518 ]
  %4728 = fadd float %4725, 0xBF947AE140000000
  %4729 = fadd float %4726, 0xBF947AE140000000
  %4730 = fadd float %4727, 0xBF947AE140000000
  %4731 = fdiv float %4728, 0x4047FD70A0000000
  %4732 = fdiv float %4729, 0x4047FD70A0000000
  %4733 = fdiv float %4730, 0x4047FD70A0000000
  %4734 = fmul float %4731, 0x3FE532D320000000
  %4735 = call float @dx.op.tertiary.f32(i32 46, float 0x3FC1270CC0000000, float %4732, float %4734), !dx.precise !20
  %4736 = call float @dx.op.tertiary.f32(i32 46, float 0x3FC3FDF540000000, float %4733, float %4735), !dx.precise !20
  %4737 = fmul float %4731, 0x3FD16C3200000000
  %4738 = call float @dx.op.tertiary.f32(i32 46, float 0x3FE59213E0000000, float %4732, float %4737), !dx.precise !20
  %4739 = call float @dx.op.tertiary.f32(i32 46, float 0x3FAB7D3140000000, float %4733, float %4738), !dx.precise !20
  %4740 = fmul float %4731, 0xBF76D571A0000000
  %4741 = call float @dx.op.tertiary.f32(i32 46, float 0x3F70A1FCE0000000, float %4732, float %4740), !dx.precise !20
  %4742 = call float @dx.op.tertiary.f32(i32 46, float 0x3FF02A5960000000, float %4733, float %4741), !dx.precise !20
  %4743 = fadd float %4736, %4739
  %4744 = fadd float %4743, %4742
  %4745 = fcmp oeq float %4744, 0.000000e+00
  %4746 = select i1 %4745, float 0x3DDB7CDFE0000000, float %4744
  %4747 = fdiv float %4736, %4746
  %4748 = fdiv float %4739, %4746
  %4749 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %4739), !dx.precise !20
  %4750 = call float @dx.op.unary.f32(i32 23, float %4749), !dx.precise !20
  %4751 = fmul float %39, %4750
  %4752 = call float @dx.op.unary.f32(i32 21, float %4751), !dx.precise !20
  %4753 = call float @dx.op.binary.f32(i32 35, float %4748, float 0x3DDB7CDFE0000000), !dx.precise !20
  %4754 = fdiv float 1.000000e+00, %4753
  %4755 = fmul float %4747, %4752
  %4756 = fmul float %4755, %4754
  %4757 = fsub float 1.000000e+00, %4747
  %4758 = fsub float %4757, %4748
  %4759 = fmul float %4758, %4752
  %4760 = fmul float %4759, %4754
  %4761 = fmul float %4756, 0x3FFA41A1C0000000
  %4762 = call float @dx.op.tertiary.f32(i32 46, float 0xBFD4C993C0000000, float %4752, float %4761), !dx.precise !20
  %4763 = call float @dx.op.tertiary.f32(i32 46, float 0xBFCE432A20000000, float %4760, float %4762), !dx.precise !20
  %4764 = fmul float %4756, 0xBFE53CB9E0000000
  %4765 = call float @dx.op.tertiary.f32(i32 46, float 0x3FF9D86600000000, float %4752, float %4764), !dx.precise !20
  %4766 = call float @dx.op.tertiary.f32(i32 46, float 0x3F91289380000000, float %4760, float %4765), !dx.precise !20
  %4767 = fmul float %4756, 0x3F8801A600000000
  %4768 = call float @dx.op.tertiary.f32(i32 46, float 0xBF80F76F00000000, float %4752, float %4767), !dx.precise !20
  %4769 = call float @dx.op.tertiary.f32(i32 46, float 0x3FEFA0EE40000000, float %4760, float %4768), !dx.precise !20
  %4770 = call float @dx.op.dot3.f32(i32 55, float %4763, float %4766, float %4769, float 0x3FD16C3200000000, float 0x3FE59213E0000000, float 0x3FAB7D3140000000), !dx.precise !20
  %4771 = fsub float %4763, %4770
  %4772 = fsub float %4766, %4770
  %4773 = fsub float %4769, %4770
  %4774 = fmul float %42, %4771
  %4775 = fmul float %42, %4772
  %4776 = fmul float %42, %4773
  %4777 = fadd float %4770, %4774
  %4778 = fadd float %4770, %4775
  %4779 = fadd float %4770, %4776
  %4780 = fmul float %4777, 0x3FE532D320000000
  %4781 = call float @dx.op.tertiary.f32(i32 46, float 0x3FC1270CC0000000, float %4778, float %4780), !dx.precise !20
  %4782 = call float @dx.op.tertiary.f32(i32 46, float 0x3FC3FDF540000000, float %4779, float %4781), !dx.precise !20
  %4783 = fmul float %4777, 0x3FD16C3200000000
  %4784 = call float @dx.op.tertiary.f32(i32 46, float 0x3FE59213E0000000, float %4778, float %4783), !dx.precise !20
  %4785 = call float @dx.op.tertiary.f32(i32 46, float 0x3FAB7D3140000000, float %4779, float %4784), !dx.precise !20
  %4786 = fmul float %4777, 0xBF76D571A0000000
  %4787 = call float @dx.op.tertiary.f32(i32 46, float 0x3F70A1FCE0000000, float %4778, float %4786), !dx.precise !20
  %4788 = call float @dx.op.tertiary.f32(i32 46, float 0x3FF02A5960000000, float %4779, float %4787), !dx.precise !20
  %4789 = fmul float %4782, 0x3FEF9756C0000000
  %4790 = call float @dx.op.tertiary.f32(i32 46, float 0xBF790A2F40000000, float %4785, float %4789), !dx.precise !20
  %4791 = call float @dx.op.tertiary.f32(i32 46, float 0x3F90560F00000000, float %4788, float %4790), !dx.precise !20
  %4792 = fmul float %4782, 0xBF7F1F7860000000
  %4793 = call float @dx.op.tertiary.f32(i32 46, float 0x3FF0079FE0000000, float %4785, float %4792), !dx.precise !20
  %4794 = call float @dx.op.tertiary.f32(i32 46, float 0x3F75D4F2A0000000, float %4788, float %4793), !dx.precise !20
  %4795 = fmul float %4782, 0x3F692BA920000000
  %4796 = call float @dx.op.tertiary.f32(i32 46, float 0xBF74DF80C0000000, float %4785, float %4795), !dx.precise !20
  %4797 = call float @dx.op.tertiary.f32(i32 46, float 0x3FF14E9060000000, float %4788, float %4796), !dx.precise !20
  %4798 = fmul float %4791, 0x4009ED81A0000000
  %4799 = call float @dx.op.tertiary.f32(i32 46, float 0xBFF8991F20000000, float %4794, float %4798), !dx.precise !20
  %4800 = call float @dx.op.tertiary.f32(i32 46, float 0xBFDFE93D20000000, float %4797, float %4799), !dx.precise !20
  %4801 = fmul float %4791, 0xBFEF040B40000000
  %4802 = call float @dx.op.tertiary.f32(i32 46, float 0x3FFE03F680000000, float %4794, float %4801), !dx.precise !20
  %4803 = call float @dx.op.tertiary.f32(i32 46, float 0x3FA546B460000000, float %4797, float %4802), !dx.precise !20
  %4804 = fmul float %4791, 0x3FAC7B8BC0000000
  %4805 = call float @dx.op.tertiary.f32(i32 46, float 0xBFCA1BEAC0000000, float %4794, float %4804), !dx.precise !20
  %4806 = call float @dx.op.tertiary.f32(i32 46, float 0x3FF0E95B00000000, float %4797, float %4805), !dx.precise !20
  %4807 = call float @dx.op.unary.f32(i32 7, float %4800), !dx.precise !20
  %4808 = call float @dx.op.unary.f32(i32 7, float %4803), !dx.precise !20
  %4809 = call float @dx.op.unary.f32(i32 7, float %4806), !dx.precise !20
  %4810 = fmul float %4807, 0x3FE39E7E60000000
  %4811 = call float @dx.op.tertiary.f32(i32 46, float 0x3FD5BABF40000000, float %4808, float %4810), !dx.precise !20
  %4812 = call float @dx.op.tertiary.f32(i32 46, float 0x3FA8421D80000000, float %4809, float %4811), !dx.precise !20
  %4813 = fmul float %4807, 0x3FB1F83740000000
  %4814 = call float @dx.op.tertiary.f32(i32 46, float 0x3FED52C560000000, float %4808, float %4813), !dx.precise !20
  %4815 = call float @dx.op.tertiary.f32(i32 46, float 0x3F8B8CF180000000, float %4809, float %4814), !dx.precise !20
  %4816 = fmul float %4807, 0x3F951C4100000000
  %4817 = call float @dx.op.tertiary.f32(i32 46, float 0x3FBC0CC3E0000000, float %4808, float %4816), !dx.precise !20
  %4818 = call float @dx.op.tertiary.f32(i32 46, float 0x3FEBD58560000000, float %4809, float %4817), !dx.precise !20
  br label %4819
; <label>:4819
  %4820 = phi float [ %1918, %1914 ], [ %2760, %2756 ], [ %4812, %4724 ], [ %4203, %4153 ]
  %4821 = phi float [ %1919, %1914 ], [ %2761, %2756 ], [ %4815, %4724 ], [ %4204, %4153 ]
  %4822 = phi float [ %1920, %1914 ], [ %2762, %2756 ], [ %4818, %4724 ], [ %4205, %4153 ]
  %4823 = fmul float %82, %4820
  %4824 = fmul float %82, %4821
  %4825 = fmul float %82, %4822
  %4826 = call i1 @dx.op.isSpecialFloat.f32(i32 10, float %4823)
  br i1 %4826, label %4827, label %4829
; <label>:4827
  %4828 = call float @dx.op.binary.f32(i32 35, float %4823, float 0.000000e+00), !dx.precise !20
  br label %4829
; <label>:4829
  %4830 = phi float [ %4828, %4827 ], [ 0.000000e+00, %4819 ]
  %4831 = call i1 @dx.op.isSpecialFloat.f32(i32 10, float %4824)
  br i1 %4831, label %4832, label %4834
; <label>:4832
  %4833 = call float @dx.op.binary.f32(i32 35, float %4824, float 0.000000e+00), !dx.precise !20
  br label %4834
; <label>:4834
  %4835 = phi float [ %4833, %4832 ], [ 0.000000e+00, %4829 ]
  %4836 = call i1 @dx.op.isSpecialFloat.f32(i32 10, float %4825)
  br i1 %4836, label %4837, label %4839
; <label>:4837
  %4838 = call float @dx.op.binary.f32(i32 35, float %4825, float 0.000000e+00), !dx.precise !20
  br label %4839
; <label>:4839
  %4840 = phi float [ %4838, %4837 ], [ 0.000000e+00, %4834 ]
  call void @dx.op.storeOutput.f32(i32 5, i32 0, i32 0, i8 0, float %4830)
  call void @dx.op.storeOutput.f32(i32 5, i32 0, i32 0, i8 1, float %4835)
  call void @dx.op.storeOutput.f32(i32 5, i32 0, i32 0, i8 2, float %4840)
  call void @dx.op.storeOutput.f32(i32 5, i32 0, i32 0, i8 3, float 1.000000e+00)
  ret void
}
