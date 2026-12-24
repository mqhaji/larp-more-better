; dxc 1.10(5607-b6a4228f)(1.10.2611.19) | -T ps_6_0 -E main -HV 2021 -O3 -Gis
; src-fnv1a64: 3ea36a71c68984b3
; LarpHdrConfig                     cbuffer      NA          NA     CB0   cb13,space50     1
define void @main() {
  %1 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 2, i32 0, i32 13, i1 false)
  %2 = call i32 @dx.op.loadInput.i32(i32 4, i32 3, i32 0, i8 0, i32 undef)
  %3 = call float @dx.op.loadInput.f32(i32 4, i32 2, i32 0, i8 0, i32 undef), !dx.precise !21
  %4 = call float @dx.op.loadInput.f32(i32 4, i32 1, i32 0, i8 0, i32 undef), !dx.precise !21
  %5 = call float @dx.op.loadInput.f32(i32 4, i32 1, i32 0, i8 1, i32 undef), !dx.precise !21
  %6 = call float @dx.op.loadInput.f32(i32 4, i32 1, i32 0, i8 2, i32 undef), !dx.precise !21
  %7 = call float @dx.op.loadInput.f32(i32 4, i32 0, i32 0, i8 0, i32 undef), !dx.precise !21
  %8 = call float @dx.op.loadInput.f32(i32 4, i32 0, i32 0, i8 1, i32 undef), !dx.precise !21
  %9 = call float @dx.op.loadInput.f32(i32 4, i32 0, i32 0, i8 2, i32 undef), !dx.precise !21
  %10 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %1, i32 0)
  %11 = extractvalue %dx.types.CBufRet.f32 %10, 2
  %12 = call float @dx.op.binary.f32(i32 35, float %11, float 4.000000e+01), !dx.precise !21
  %13 = call float @dx.op.binary.f32(i32 36, float %12, float 1.000000e+03), !dx.precise !21
  %14 = fmul float %4, 0x3FFB47E380000000
  %15 = call float @dx.op.tertiary.f32(i32 46, float 0xBFE3E5B8A0000000, float %5, float %14), !dx.precise !21
  %16 = call float @dx.op.tertiary.f32(i32 46, float 0xBFB5507420000000, float %6, float %15), !dx.precise !21
  %17 = fmul float %4, 0xBFC0AC3E00000000
  %18 = call float @dx.op.tertiary.f32(i32 46, float 0x3FF240BC80000000, float %5, float %17), !dx.precise !21
  %19 = call float @dx.op.tertiary.f32(i32 46, float 0xBF859A5B60000000, float %6, float %18), !dx.precise !21
  %20 = fmul float %4, 0xBF98945600000000
  %21 = call float @dx.op.tertiary.f32(i32 46, float 0xBFC0820E20000000, float %5, float %20), !dx.precise !21
  %22 = call float @dx.op.tertiary.f32(i32 46, float 0x3FF2729320000000, float %6, float %21), !dx.precise !21
  %23 = fdiv float %16, %13
  %24 = fdiv float %19, %13
  %25 = fdiv float %22, %13
  %26 = call float @dx.op.unary.f32(i32 6, float %23), !dx.precise !21
  %27 = fcmp ugt float %26, 0.000000e+00
  br i1 %27, label %28, label %35
; <label>:28
  %29 = call float @dx.op.unary.f32(i32 23, float %26), !dx.precise !21
  %30 = fmul float %29, 0x3FDAAAAAA0000000
  %31 = call float @dx.op.unary.f32(i32 21, float %30), !dx.precise !21
  %32 = fcmp olt float %23, 0.000000e+00
  %33 = fsub float -0.000000e+00, %31
  %34 = select i1 %32, float %33, float %31
  br label %35
; <label>:35
  %36 = phi float [ %34, %28 ], [ 0.000000e+00, %0 ]
  %37 = call float @dx.op.unary.f32(i32 6, float %24), !dx.precise !21
  %38 = fcmp ugt float %37, 0.000000e+00
  br i1 %38, label %39, label %46
; <label>:39
  %40 = call float @dx.op.unary.f32(i32 23, float %37), !dx.precise !21
  %41 = fmul float %40, 0x3FDAAAAAA0000000
  %42 = call float @dx.op.unary.f32(i32 21, float %41), !dx.precise !21
  %43 = fcmp olt float %24, 0.000000e+00
  %44 = fsub float -0.000000e+00, %42
  %45 = select i1 %43, float %44, float %42
  br label %46
; <label>:46
  %47 = phi float [ %45, %39 ], [ 0.000000e+00, %35 ]
  %48 = call float @dx.op.unary.f32(i32 6, float %25), !dx.precise !21
  %49 = fcmp ugt float %48, 0.000000e+00
  br i1 %49, label %50, label %57
; <label>:50
  %51 = call float @dx.op.unary.f32(i32 23, float %48), !dx.precise !21
  %52 = fmul float %51, 0x3FDAAAAAA0000000
  %53 = call float @dx.op.unary.f32(i32 21, float %52), !dx.precise !21
  %54 = fcmp olt float %25, 0.000000e+00
  %55 = fsub float -0.000000e+00, %53
  %56 = select i1 %54, float %55, float %53
  br label %57
; <label>:57
  %58 = phi float [ %56, %50 ], [ 0.000000e+00, %46 ]
  %59 = icmp ult i32 %2, 14
  br i1 %59, label %60, label %305
; <label>:60
  %61 = icmp ult i32 %2, 7
  br i1 %61, label %62, label %138
; <label>:62
  %63 = icmp ult i32 %2, 4
  br i1 %63, label %64, label %79
; <label>:64
  %65 = icmp ult i32 %2, 2
  br i1 %65, label %782, label %66
; <label>:66
  %67 = icmp eq i32 %2, 2
  br i1 %67, label %68, label %72
; <label>:68
  %69 = call float @dx.op.binary.f32(i32 36, float %7, float %36), !dx.precise !21
  %70 = call float @dx.op.binary.f32(i32 36, float %8, float %47), !dx.precise !21
  %71 = call float @dx.op.binary.f32(i32 36, float %9, float %58), !dx.precise !21
  br label %782
; <label>:72
  %73 = call float @dx.op.binary.f32(i32 35, float %7, float 0.000000e+00), !dx.precise !21
  %74 = call float @dx.op.binary.f32(i32 35, float %8, float 0.000000e+00), !dx.precise !21
  %75 = call float @dx.op.binary.f32(i32 35, float %9, float 0.000000e+00), !dx.precise !21
  %76 = fmul float %36, %73
  %77 = fmul float %47, %74
  %78 = fmul float %58, %75
  br label %782
; <label>:79
  %80 = icmp eq i32 %2, 4
  br i1 %80, label %81, label %112
; <label>:81
  %82 = call float @dx.op.unary.f32(i32 7, float %36), !dx.precise !21
  %83 = call float @dx.op.unary.f32(i32 7, float %47), !dx.precise !21
  %84 = call float @dx.op.unary.f32(i32 7, float %58), !dx.precise !21
  %85 = call float @dx.op.unary.f32(i32 7, float %7), !dx.precise !21
  %86 = call float @dx.op.unary.f32(i32 7, float %8), !dx.precise !21
  %87 = call float @dx.op.unary.f32(i32 7, float %9), !dx.precise !21
  %88 = fsub float 1.000000e+00, %82
  %89 = fsub float 1.000000e+00, %83
  %90 = fsub float 1.000000e+00, %84
  %91 = call float @dx.op.binary.f32(i32 35, float %85, float 0x3EB0C6F7A0000000), !dx.precise !21
  %92 = call float @dx.op.binary.f32(i32 35, float %86, float 0x3EB0C6F7A0000000), !dx.precise !21
  %93 = call float @dx.op.binary.f32(i32 35, float %87, float 0x3EB0C6F7A0000000), !dx.precise !21
  %94 = fdiv float 1.000000e+00, %91
  %95 = fdiv float 1.000000e+00, %92
  %96 = fdiv float 1.000000e+00, %93
  %97 = fmul float %88, %94
  %98 = fmul float %89, %95
  %99 = fmul float %90, %96
  %100 = fsub float 1.000000e+00, %97
  %101 = fsub float 1.000000e+00, %98
  %102 = fsub float 1.000000e+00, %99
  %103 = call float @dx.op.unary.f32(i32 7, float %100), !dx.precise !21
  %104 = call float @dx.op.unary.f32(i32 7, float %101), !dx.precise !21
  %105 = call float @dx.op.unary.f32(i32 7, float %102), !dx.precise !21
  %106 = fsub float %36, %82
  %107 = fsub float %47, %83
  %108 = fsub float %58, %84
  %109 = fadd float %106, %103
  %110 = fadd float %107, %104
  %111 = fadd float %108, %105
  br label %782
; <label>:112
  %113 = icmp eq i32 %2, 5
  br i1 %113, label %114, label %127
; <label>:114
  %115 = fadd float %7, %36
  %116 = fadd float %8, %47
  %117 = fadd float %9, %58
  %118 = fadd float %115, -1.000000e+00
  %119 = fadd float %116, -1.000000e+00
  %120 = fadd float %117, -1.000000e+00
  %121 = call float @dx.op.binary.f32(i32 36, float %36, float 0.000000e+00), !dx.precise !21
  %122 = call float @dx.op.binary.f32(i32 36, float %47, float 0.000000e+00), !dx.precise !21
  %123 = call float @dx.op.binary.f32(i32 36, float %58, float 0.000000e+00), !dx.precise !21
  %124 = call float @dx.op.binary.f32(i32 35, float %121, float %118), !dx.precise !21
  %125 = call float @dx.op.binary.f32(i32 35, float %122, float %119), !dx.precise !21
  %126 = call float @dx.op.binary.f32(i32 35, float %123, float %120), !dx.precise !21
  br label %782
; <label>:127
  %128 = fmul float %8, 0x3FE6E2EB20000000
  %129 = call float @dx.op.tertiary.f32(i32 46, float 0x3FCB367A00000000, float %7, float %128), !dx.precise !21
  %130 = call float @dx.op.tertiary.f32(i32 46, float 0x3FB27BB300000000, float %9, float %129), !dx.precise !21
  %131 = fmul float %47, 0x3FE6E2EB20000000
  %132 = call float @dx.op.tertiary.f32(i32 46, float 0x3FCB367A00000000, float %36, float %131), !dx.precise !21
  %133 = call float @dx.op.tertiary.f32(i32 46, float 0x3FB27BB300000000, float %58, float %132), !dx.precise !21
  %134 = fcmp olt float %130, %133
  %135 = select i1 %134, float %7, float %36
  %136 = select i1 %134, float %8, float %47
  %137 = select i1 %134, float %9, float %58
  br label %782
; <label>:138
  %139 = icmp ult i32 %2, 11
  br i1 %139, label %140, label %213
; <label>:140
  %141 = icmp eq i32 %2, 7
  br i1 %141, label %142, label %146
; <label>:142
  %143 = call float @dx.op.binary.f32(i32 35, float %7, float %36), !dx.precise !21
  %144 = call float @dx.op.binary.f32(i32 35, float %8, float %47), !dx.precise !21
  %145 = call float @dx.op.binary.f32(i32 35, float %9, float %58), !dx.precise !21
  br label %782
; <label>:146
  %147 = icmp eq i32 %2, 8
  br i1 %147, label %148, label %176
; <label>:148
  %149 = call float @dx.op.unary.f32(i32 7, float %36), !dx.precise !21
  %150 = call float @dx.op.unary.f32(i32 7, float %47), !dx.precise !21
  %151 = call float @dx.op.unary.f32(i32 7, float %58), !dx.precise !21
  %152 = call float @dx.op.unary.f32(i32 7, float %7), !dx.precise !21
  %153 = call float @dx.op.unary.f32(i32 7, float %8), !dx.precise !21
  %154 = call float @dx.op.unary.f32(i32 7, float %9), !dx.precise !21
  %155 = fsub float 1.000000e+00, %149
  %156 = fsub float 1.000000e+00, %150
  %157 = fsub float 1.000000e+00, %151
  %158 = fsub float 1.000000e+00, %152
  %159 = fsub float 1.000000e+00, %153
  %160 = fsub float 1.000000e+00, %154
  %161 = fmul float %155, %158
  %162 = fmul float %156, %159
  %163 = fmul float %157, %160
  %164 = fsub float 1.000000e+00, %161
  %165 = fsub float 1.000000e+00, %162
  %166 = fsub float 1.000000e+00, %163
  %167 = call float @dx.op.unary.f32(i32 7, float %164), !dx.precise !21
  %168 = call float @dx.op.unary.f32(i32 7, float %165), !dx.precise !21
  %169 = call float @dx.op.unary.f32(i32 7, float %166), !dx.precise !21
  %170 = fsub float %36, %149
  %171 = fsub float %47, %150
  %172 = fsub float %58, %151
  %173 = fadd float %170, %167
  %174 = fadd float %171, %168
  %175 = fadd float %172, %169
  br label %782
; <label>:176
  %177 = icmp eq i32 %2, 9
  br i1 %177, label %178, label %206
; <label>:178
  %179 = call float @dx.op.unary.f32(i32 7, float %36), !dx.precise !21
  %180 = call float @dx.op.unary.f32(i32 7, float %47), !dx.precise !21
  %181 = call float @dx.op.unary.f32(i32 7, float %58), !dx.precise !21
  %182 = call float @dx.op.unary.f32(i32 7, float %7), !dx.precise !21
  %183 = call float @dx.op.unary.f32(i32 7, float %8), !dx.precise !21
  %184 = call float @dx.op.unary.f32(i32 7, float %9), !dx.precise !21
  %185 = fsub float 1.000000e+00, %182
  %186 = fsub float 1.000000e+00, %183
  %187 = fsub float 1.000000e+00, %184
  %188 = call float @dx.op.binary.f32(i32 35, float %185, float 0x3EB0C6F7A0000000), !dx.precise !21
  %189 = call float @dx.op.binary.f32(i32 35, float %186, float 0x3EB0C6F7A0000000), !dx.precise !21
  %190 = call float @dx.op.binary.f32(i32 35, float %187, float 0x3EB0C6F7A0000000), !dx.precise !21
  %191 = fdiv float 1.000000e+00, %188
  %192 = fdiv float 1.000000e+00, %189
  %193 = fdiv float 1.000000e+00, %190
  %194 = fmul float %179, %191
  %195 = fmul float %180, %192
  %196 = fmul float %181, %193
  %197 = call float @dx.op.unary.f32(i32 7, float %194), !dx.precise !21
  %198 = call float @dx.op.unary.f32(i32 7, float %195), !dx.precise !21
  %199 = call float @dx.op.unary.f32(i32 7, float %196), !dx.precise !21
  %200 = fsub float %36, %179
  %201 = fsub float %47, %180
  %202 = fsub float %58, %181
  %203 = fadd float %200, %197
  %204 = fadd float %201, %198
  %205 = fadd float %202, %199
  br label %782
; <label>:206
  %207 = call float @dx.op.binary.f32(i32 35, float %7, float 0.000000e+00), !dx.precise !21
  %208 = call float @dx.op.binary.f32(i32 35, float %8, float 0.000000e+00), !dx.precise !21
  %209 = call float @dx.op.binary.f32(i32 35, float %9, float 0.000000e+00), !dx.precise !21
  %210 = fadd float %36, %207
  %211 = fadd float %47, %208
  %212 = fadd float %58, %209
  br label %782
; <label>:213
  %214 = icmp eq i32 %2, 11
  br i1 %214, label %215, label %226
; <label>:215
  %216 = fmul float %8, 0x3FE6E2EB20000000
  %217 = call float @dx.op.tertiary.f32(i32 46, float 0x3FCB367A00000000, float %7, float %216), !dx.precise !21
  %218 = call float @dx.op.tertiary.f32(i32 46, float 0x3FB27BB300000000, float %9, float %217), !dx.precise !21
  %219 = fmul float %47, 0x3FE6E2EB20000000
  %220 = call float @dx.op.tertiary.f32(i32 46, float 0x3FCB367A00000000, float %36, float %219), !dx.precise !21
  %221 = call float @dx.op.tertiary.f32(i32 46, float 0x3FB27BB300000000, float %58, float %220), !dx.precise !21
  %222 = fcmp ogt float %218, %221
  %223 = select i1 %222, float %7, float %36
  %224 = select i1 %222, float %8, float %47
  %225 = select i1 %222, float %9, float %58
  br label %782
; <label>:226
  %227 = icmp eq i32 %2, 12
  %228 = call float @dx.op.unary.f32(i32 7, float %36), !dx.precise !21
  %229 = call float @dx.op.unary.f32(i32 7, float %47), !dx.precise !21
  %230 = call float @dx.op.unary.f32(i32 7, float %58), !dx.precise !21
  %231 = call float @dx.op.unary.f32(i32 7, float %7), !dx.precise !21
  %232 = call float @dx.op.unary.f32(i32 7, float %8), !dx.precise !21
  %233 = call float @dx.op.unary.f32(i32 7, float %9), !dx.precise !21
  %234 = fmul float %231, 2.000000e+00
  %235 = fmul float %232, 2.000000e+00
  %236 = fmul float %233, 2.000000e+00
  %237 = fsub float 1.000000e+00, %231
  %238 = fsub float 1.000000e+00, %232
  %239 = fsub float 1.000000e+00, %233
  %240 = fsub float %36, %228
  %241 = fsub float %47, %229
  %242 = fsub float %58, %230
  br i1 %227, label %243, label %268
; <label>:243
  %244 = fmul float %228, %234
  %245 = fmul float %229, %235
  %246 = fmul float %230, %236
  %247 = fsub float 1.000000e+00, %228
  %248 = fsub float 1.000000e+00, %229
  %249 = fsub float 1.000000e+00, %230
  %250 = fmul float %237, -2.000000e+00
  %251 = fmul float %238, -2.000000e+00
  %252 = fmul float %239, -2.000000e+00
  %253 = call float @dx.op.tertiary.f32(i32 46, float %250, float %247, float 1.000000e+00), !dx.precise !21
  %254 = call float @dx.op.tertiary.f32(i32 46, float %251, float %248, float 1.000000e+00), !dx.precise !21
  %255 = call float @dx.op.tertiary.f32(i32 46, float %252, float %249, float 1.000000e+00), !dx.precise !21
  %256 = fcmp olt float %228, 5.000000e-01
  %257 = fcmp olt float %229, 5.000000e-01
  %258 = fcmp olt float %230, 5.000000e-01
  %259 = select i1 %256, float %244, float %253
  %260 = select i1 %257, float %245, float %254
  %261 = select i1 %258, float %246, float %255
  %262 = call float @dx.op.unary.f32(i32 7, float %259), !dx.precise !21
  %263 = call float @dx.op.unary.f32(i32 7, float %260), !dx.precise !21
  %264 = call float @dx.op.unary.f32(i32 7, float %261), !dx.precise !21
  %265 = fadd float %240, %262
  %266 = fadd float %241, %263
  %267 = fadd float %242, %264
  br label %782
; <label>:268
  %269 = call float @dx.op.tertiary.f32(i32 46, float -2.000000e+00, float %231, float 1.000000e+00), !dx.precise !21
  %270 = call float @dx.op.tertiary.f32(i32 46, float -2.000000e+00, float %232, float 1.000000e+00), !dx.precise !21
  %271 = call float @dx.op.tertiary.f32(i32 46, float -2.000000e+00, float %233, float 1.000000e+00), !dx.precise !21
  %272 = call float @dx.op.tertiary.f32(i32 46, float %228, float %269, float %234), !dx.precise !21
  %273 = call float @dx.op.tertiary.f32(i32 46, float %229, float %270, float %235), !dx.precise !21
  %274 = call float @dx.op.tertiary.f32(i32 46, float %230, float %271, float %236), !dx.precise !21
  %275 = fmul float %228, %272
  %276 = fmul float %229, %273
  %277 = fmul float %230, %274
  %278 = fmul float %228, 2.000000e+00
  %279 = fmul float %229, 2.000000e+00
  %280 = fmul float %230, 2.000000e+00
  %281 = fmul float %278, %237
  %282 = fmul float %279, %238
  %283 = fmul float %280, %239
  %284 = call float @dx.op.tertiary.f32(i32 46, float 2.000000e+00, float %231, float -1.000000e+00), !dx.precise !21
  %285 = call float @dx.op.tertiary.f32(i32 46, float 2.000000e+00, float %232, float -1.000000e+00), !dx.precise !21
  %286 = call float @dx.op.tertiary.f32(i32 46, float 2.000000e+00, float %233, float -1.000000e+00), !dx.precise !21
  %287 = call float @dx.op.unary.f32(i32 24, float %228), !dx.precise !21
  %288 = call float @dx.op.unary.f32(i32 24, float %229), !dx.precise !21
  %289 = call float @dx.op.unary.f32(i32 24, float %230), !dx.precise !21
  %290 = call float @dx.op.tertiary.f32(i32 46, float %287, float %284, float %281), !dx.precise !21
  %291 = call float @dx.op.tertiary.f32(i32 46, float %288, float %285, float %282), !dx.precise !21
  %292 = call float @dx.op.tertiary.f32(i32 46, float %289, float %286, float %283), !dx.precise !21
  %293 = fcmp olt float %231, 5.000000e-01
  %294 = fcmp olt float %232, 5.000000e-01
  %295 = fcmp olt float %233, 5.000000e-01
  %296 = select i1 %293, float %275, float %290
  %297 = select i1 %294, float %276, float %291
  %298 = select i1 %295, float %277, float %292
  %299 = call float @dx.op.unary.f32(i32 7, float %296), !dx.precise !21
  %300 = call float @dx.op.unary.f32(i32 7, float %297), !dx.precise !21
  %301 = call float @dx.op.unary.f32(i32 7, float %298), !dx.precise !21
  %302 = fadd float %240, %299
  %303 = fadd float %241, %300
  %304 = fadd float %242, %301
  br label %782
; <label>:305
  %306 = icmp ult i32 %2, 21
  br i1 %306, label %307, label %488
; <label>:307
  %308 = icmp ult i32 %2, 17
  br i1 %308, label %309, label %418
; <label>:309
  %310 = icmp eq i32 %2, 14
  br i1 %310, label %311, label %351
; <label>:311
  %312 = call float @dx.op.unary.f32(i32 7, float %36), !dx.precise !21
  %313 = call float @dx.op.unary.f32(i32 7, float %47), !dx.precise !21
  %314 = call float @dx.op.unary.f32(i32 7, float %58), !dx.precise !21
  %315 = call float @dx.op.unary.f32(i32 7, float %7), !dx.precise !21
  %316 = call float @dx.op.unary.f32(i32 7, float %8), !dx.precise !21
  %317 = call float @dx.op.unary.f32(i32 7, float %9), !dx.precise !21
  %318 = fmul float %315, 2.000000e+00
  %319 = fmul float %316, 2.000000e+00
  %320 = fmul float %317, 2.000000e+00
  %321 = fmul float %312, %318
  %322 = fmul float %313, %319
  %323 = fmul float %314, %320
  %324 = fsub float 1.000000e+00, %312
  %325 = fsub float 1.000000e+00, %313
  %326 = fsub float 1.000000e+00, %314
  %327 = fsub float 1.000000e+00, %315
  %328 = fsub float 1.000000e+00, %316
  %329 = fsub float 1.000000e+00, %317
  %330 = fmul float %327, -2.000000e+00
  %331 = fmul float %328, -2.000000e+00
  %332 = fmul float %329, -2.000000e+00
  %333 = call float @dx.op.tertiary.f32(i32 46, float %330, float %324, float 1.000000e+00), !dx.precise !21
  %334 = call float @dx.op.tertiary.f32(i32 46, float %331, float %325, float 1.000000e+00), !dx.precise !21
  %335 = call float @dx.op.tertiary.f32(i32 46, float %332, float %326, float 1.000000e+00), !dx.precise !21
  %336 = fcmp olt float %315, 5.000000e-01
  %337 = fcmp olt float %316, 5.000000e-01
  %338 = fcmp olt float %317, 5.000000e-01
  %339 = select i1 %336, float %321, float %333
  %340 = select i1 %337, float %322, float %334
  %341 = select i1 %338, float %323, float %335
  %342 = call float @dx.op.unary.f32(i32 7, float %339), !dx.precise !21
  %343 = call float @dx.op.unary.f32(i32 7, float %340), !dx.precise !21
  %344 = call float @dx.op.unary.f32(i32 7, float %341), !dx.precise !21
  %345 = fsub float %36, %312
  %346 = fsub float %47, %313
  %347 = fsub float %58, %314
  %348 = fadd float %345, %342
  %349 = fadd float %346, %343
  %350 = fadd float %347, %344
  br label %782
; <label>:351
  %352 = icmp eq i32 %2, 15
  br i1 %352, label %353, label %405
; <label>:353
  %354 = call float @dx.op.unary.f32(i32 7, float %36), !dx.precise !21
  %355 = call float @dx.op.unary.f32(i32 7, float %47), !dx.precise !21
  %356 = call float @dx.op.unary.f32(i32 7, float %58), !dx.precise !21
  %357 = call float @dx.op.unary.f32(i32 7, float %7), !dx.precise !21
  %358 = call float @dx.op.unary.f32(i32 7, float %8), !dx.precise !21
  %359 = call float @dx.op.unary.f32(i32 7, float %9), !dx.precise !21
  %360 = fadd float %357, %357
  %361 = fadd float %358, %358
  %362 = fadd float %359, %359
  %363 = call float @dx.op.binary.f32(i32 35, float %360, float 0x3EB0C6F7A0000000), !dx.precise !21
  %364 = call float @dx.op.binary.f32(i32 35, float %361, float 0x3EB0C6F7A0000000), !dx.precise !21
  %365 = call float @dx.op.binary.f32(i32 35, float %362, float 0x3EB0C6F7A0000000), !dx.precise !21
  %366 = fdiv float 1.000000e+00, %363
  %367 = fdiv float 1.000000e+00, %364
  %368 = fdiv float 1.000000e+00, %365
  %369 = fsub float 1.000000e+00, %354
  %370 = fsub float 1.000000e+00, %355
  %371 = fsub float 1.000000e+00, %356
  %372 = fsub float -0.000000e+00, %369
  %373 = fsub float -0.000000e+00, %370
  %374 = fsub float -0.000000e+00, %371
  %375 = call float @dx.op.tertiary.f32(i32 46, float %372, float %366, float 1.000000e+00), !dx.precise !21
  %376 = call float @dx.op.tertiary.f32(i32 46, float %373, float %367, float 1.000000e+00), !dx.precise !21
  %377 = call float @dx.op.tertiary.f32(i32 46, float %374, float %368, float 1.000000e+00), !dx.precise !21
  %378 = call float @dx.op.tertiary.f32(i32 46, float -2.000000e+00, float %357, float 2.000000e+00), !dx.precise !21
  %379 = call float @dx.op.tertiary.f32(i32 46, float -2.000000e+00, float %358, float 2.000000e+00), !dx.precise !21
  %380 = call float @dx.op.tertiary.f32(i32 46, float -2.000000e+00, float %359, float 2.000000e+00), !dx.precise !21
  %381 = call float @dx.op.binary.f32(i32 35, float %378, float 0x3EB0C6F7A0000000), !dx.precise !21
  %382 = call float @dx.op.binary.f32(i32 35, float %379, float 0x3EB0C6F7A0000000), !dx.precise !21
  %383 = call float @dx.op.binary.f32(i32 35, float %380, float 0x3EB0C6F7A0000000), !dx.precise !21
  %384 = fdiv float 1.000000e+00, %381
  %385 = fdiv float 1.000000e+00, %382
  %386 = fdiv float 1.000000e+00, %383
  %387 = fmul float %354, %384
  %388 = fmul float %355, %385
  %389 = fmul float %356, %386
  %390 = fcmp olt float %357, 5.000000e-01
  %391 = fcmp olt float %358, 5.000000e-01
  %392 = fcmp olt float %359, 5.000000e-01
  %393 = select i1 %390, float %375, float %387
  %394 = select i1 %391, float %376, float %388
  %395 = select i1 %392, float %377, float %389
  %396 = call float @dx.op.unary.f32(i32 7, float %393), !dx.precise !21
  %397 = call float @dx.op.unary.f32(i32 7, float %394), !dx.precise !21
  %398 = call float @dx.op.unary.f32(i32 7, float %395), !dx.precise !21
  %399 = fsub float %36, %354
  %400 = fsub float %47, %355
  %401 = fsub float %58, %356
  %402 = fadd float %399, %396
  %403 = fadd float %400, %397
  %404 = fadd float %401, %398
  br label %782
; <label>:405
  %406 = call float @dx.op.tertiary.f32(i32 46, float 2.000000e+00, float %7, float -1.000000e+00), !dx.precise !21
  %407 = call float @dx.op.tertiary.f32(i32 46, float 2.000000e+00, float %8, float -1.000000e+00), !dx.precise !21
  %408 = call float @dx.op.tertiary.f32(i32 46, float 2.000000e+00, float %9, float -1.000000e+00), !dx.precise !21
  %409 = fadd float %36, %406
  %410 = fadd float %47, %407
  %411 = fadd float %58, %408
  %412 = call float @dx.op.binary.f32(i32 36, float %36, float 0.000000e+00), !dx.precise !21
  %413 = call float @dx.op.binary.f32(i32 36, float %47, float 0.000000e+00), !dx.precise !21
  %414 = call float @dx.op.binary.f32(i32 36, float %58, float 0.000000e+00), !dx.precise !21
  %415 = call float @dx.op.binary.f32(i32 35, float %412, float %409), !dx.precise !21
  %416 = call float @dx.op.binary.f32(i32 35, float %413, float %410), !dx.precise !21
  %417 = call float @dx.op.binary.f32(i32 35, float %414, float %411), !dx.precise !21
  br label %782
; <label>:418
  %419 = icmp eq i32 %2, 17
  br i1 %419, label %420, label %439
; <label>:420
  %421 = call float @dx.op.tertiary.f32(i32 46, float 2.000000e+00, float %7, float -1.000000e+00), !dx.precise !21
  %422 = call float @dx.op.tertiary.f32(i32 46, float 2.000000e+00, float %8, float -1.000000e+00), !dx.precise !21
  %423 = call float @dx.op.tertiary.f32(i32 46, float 2.000000e+00, float %9, float -1.000000e+00), !dx.precise !21
  %424 = call float @dx.op.binary.f32(i32 35, float %421, float %36), !dx.precise !21
  %425 = call float @dx.op.binary.f32(i32 35, float %422, float %47), !dx.precise !21
  %426 = call float @dx.op.binary.f32(i32 35, float %423, float %58), !dx.precise !21
  %427 = fadd float %7, %7
  %428 = fadd float %8, %8
  %429 = fadd float %9, %9
  %430 = call float @dx.op.binary.f32(i32 36, float %427, float %36), !dx.precise !21
  %431 = call float @dx.op.binary.f32(i32 36, float %428, float %47), !dx.precise !21
  %432 = call float @dx.op.binary.f32(i32 36, float %429, float %58), !dx.precise !21
  %433 = fcmp olt float %7, 5.000000e-01
  %434 = fcmp olt float %8, 5.000000e-01
  %435 = fcmp olt float %9, 5.000000e-01
  %436 = select i1 %433, float %430, float %424
  %437 = select i1 %434, float %431, float %425
  %438 = select i1 %435, float %432, float %426
  br label %782
; <label>:439
  %440 = icmp eq i32 %2, 18
  br i1 %440, label %441, label %454
; <label>:441
  %442 = call float @dx.op.tertiary.f32(i32 46, float 2.000000e+00, float %7, float -1.000000e+00), !dx.precise !21
  %443 = call float @dx.op.tertiary.f32(i32 46, float 2.000000e+00, float %8, float -1.000000e+00), !dx.precise !21
  %444 = call float @dx.op.tertiary.f32(i32 46, float 2.000000e+00, float %9, float -1.000000e+00), !dx.precise !21
  %445 = fadd float %36, %442
  %446 = fadd float %47, %443
  %447 = fadd float %58, %444
  %448 = fcmp olt float %445, 5.000000e-01
  %449 = fcmp olt float %446, 5.000000e-01
  %450 = fcmp olt float %447, 5.000000e-01
  %451 = select i1 %448, float 0.000000e+00, float 1.000000e+00
  %452 = select i1 %449, float 0.000000e+00, float 1.000000e+00
  %453 = select i1 %450, float 0.000000e+00, float 1.000000e+00
  br label %782
; <label>:454
  %455 = icmp eq i32 %2, 19
  br i1 %455, label %456, label %463
; <label>:456
  %457 = fsub float %7, %36
  %458 = fsub float %8, %47
  %459 = fsub float %9, %58
  %460 = call float @dx.op.unary.f32(i32 6, float %457), !dx.precise !21
  %461 = call float @dx.op.unary.f32(i32 6, float %458), !dx.precise !21
  %462 = call float @dx.op.unary.f32(i32 6, float %459), !dx.precise !21
  br label %782
; <label>:463
  %464 = call float @dx.op.unary.f32(i32 7, float %36), !dx.precise !21
  %465 = call float @dx.op.unary.f32(i32 7, float %47), !dx.precise !21
  %466 = call float @dx.op.unary.f32(i32 7, float %58), !dx.precise !21
  %467 = call float @dx.op.unary.f32(i32 7, float %7), !dx.precise !21
  %468 = call float @dx.op.unary.f32(i32 7, float %8), !dx.precise !21
  %469 = call float @dx.op.unary.f32(i32 7, float %9), !dx.precise !21
  %470 = fadd float %464, %467
  %471 = fadd float %465, %468
  %472 = fadd float %466, %469
  %473 = fmul float %467, -2.000000e+00
  %474 = fmul float %468, -2.000000e+00
  %475 = fmul float %469, -2.000000e+00
  %476 = call float @dx.op.tertiary.f32(i32 46, float %473, float %464, float %470), !dx.precise !21
  %477 = call float @dx.op.tertiary.f32(i32 46, float %474, float %465, float %471), !dx.precise !21
  %478 = call float @dx.op.tertiary.f32(i32 46, float %475, float %466, float %472), !dx.precise !21
  %479 = call float @dx.op.unary.f32(i32 7, float %476), !dx.precise !21
  %480 = call float @dx.op.unary.f32(i32 7, float %477), !dx.precise !21
  %481 = call float @dx.op.unary.f32(i32 7, float %478), !dx.precise !21
  %482 = fsub float %36, %464
  %483 = fsub float %47, %465
  %484 = fsub float %58, %466
  %485 = fadd float %482, %479
  %486 = fadd float %483, %480
  %487 = fadd float %484, %481
  br label %782
; <label>:488
  %489 = icmp ult i32 %2, 23
  br i1 %489, label %490, label %533
; <label>:490
  %491 = icmp eq i32 %2, 21
  br i1 %491, label %492, label %502
; <label>:492
  %493 = fsub float %36, %7
  %494 = fsub float %47, %8
  %495 = fsub float %58, %9
  %496 = call float @dx.op.binary.f32(i32 36, float %36, float 0.000000e+00), !dx.precise !21
  %497 = call float @dx.op.binary.f32(i32 36, float %47, float 0.000000e+00), !dx.precise !21
  %498 = call float @dx.op.binary.f32(i32 36, float %58, float 0.000000e+00), !dx.precise !21
  %499 = call float @dx.op.binary.f32(i32 35, float %496, float %493), !dx.precise !21
  %500 = call float @dx.op.binary.f32(i32 35, float %497, float %494), !dx.precise !21
  %501 = call float @dx.op.binary.f32(i32 35, float %498, float %495), !dx.precise !21
  br label %782
; <label>:502
  %503 = call float @dx.op.unary.f32(i32 7, float %36), !dx.precise !21
  %504 = call float @dx.op.unary.f32(i32 7, float %47), !dx.precise !21
  %505 = call float @dx.op.unary.f32(i32 7, float %58), !dx.precise !21
  %506 = call float @dx.op.unary.f32(i32 7, float %7), !dx.precise !21
  %507 = call float @dx.op.unary.f32(i32 7, float %8), !dx.precise !21
  %508 = call float @dx.op.unary.f32(i32 7, float %9), !dx.precise !21
  %509 = call float @dx.op.binary.f32(i32 35, float %506, float 0x3EB0C6F7A0000000), !dx.precise !21
  %510 = call float @dx.op.binary.f32(i32 35, float %507, float 0x3EB0C6F7A0000000), !dx.precise !21
  %511 = call float @dx.op.binary.f32(i32 35, float %508, float 0x3EB0C6F7A0000000), !dx.precise !21
  %512 = fdiv float 1.000000e+00, %509
  %513 = fdiv float 1.000000e+00, %510
  %514 = fdiv float 1.000000e+00, %511
  %515 = fmul float %503, %512
  %516 = fmul float %504, %513
  %517 = fmul float %505, %514
  %518 = fcmp ogt float %506, 0.000000e+00
  %519 = fcmp ogt float %507, 0.000000e+00
  %520 = fcmp ogt float %508, 0.000000e+00
  %521 = select i1 %518, float %515, float 0.000000e+00
  %522 = select i1 %519, float %516, float 0.000000e+00
  %523 = select i1 %520, float %517, float 0.000000e+00
  %524 = call float @dx.op.unary.f32(i32 7, float %521), !dx.precise !21
  %525 = call float @dx.op.unary.f32(i32 7, float %522), !dx.precise !21
  %526 = call float @dx.op.unary.f32(i32 7, float %523), !dx.precise !21
  %527 = fsub float %36, %503
  %528 = fsub float %47, %504
  %529 = fsub float %58, %505
  %530 = fadd float %527, %524
  %531 = fadd float %528, %525
  %532 = fadd float %529, %526
  br label %782
; <label>:533
  %534 = call float @dx.op.unary.f32(i32 7, float %36), !dx.precise !21
  %535 = call float @dx.op.unary.f32(i32 7, float %47), !dx.precise !21
  %536 = call float @dx.op.unary.f32(i32 7, float %58), !dx.precise !21
  %537 = call float @dx.op.unary.f32(i32 7, float %7), !dx.precise !21
  %538 = call float @dx.op.unary.f32(i32 7, float %8), !dx.precise !21
  %539 = call float @dx.op.unary.f32(i32 7, float %9), !dx.precise !21
  %540 = call float @dx.op.binary.f32(i32 36, float %538, float %539), !dx.precise !21
  %541 = call float @dx.op.binary.f32(i32 36, float %537, float %540), !dx.precise !21
  %542 = call float @dx.op.binary.f32(i32 35, float %538, float %539), !dx.precise !21
  %543 = call float @dx.op.binary.f32(i32 35, float %537, float %542), !dx.precise !21
  %544 = fsub float %543, %541
  %545 = fcmp une float %544, 0.000000e+00
  br i1 %545, label %546, label %587
; <label>:546
  %547 = fsub float %537, %538
  %548 = fsub float %538, %539
  %549 = fcmp oeq float %547, 0.000000e+00
  br i1 %549, label %550, label %553
; <label>:550
  %551 = fcmp olt float %548, 0.000000e+00
  %552 = select i1 %551, float -5.000000e-01, float 5.000000e-01
  br label %582
; <label>:553
  %554 = fdiv float %548, %547
  %555 = call float @dx.op.unary.f32(i32 6, float %554), !dx.precise !21
  %556 = fcmp ogt float %555, 1.000000e+00
  %557 = fdiv float 1.000000e+00, %555
  %558 = select i1 %556, float %557, float %555
  %559 = fmul float %558, %558
  %560 = call float @dx.op.tertiary.f32(i32 46, float %559, float 0x3F9555CBE0000000, float 0xBFB5CB46C0000000), !dx.precise !21
  %561 = call float @dx.op.tertiary.f32(i32 46, float %560, float %559, float 0x3FC70EDC40000000), !dx.precise !21
  %562 = call float @dx.op.tertiary.f32(i32 46, float %561, float %559, float 0xBFD523A080000000), !dx.precise !21
  %563 = call float @dx.op.tertiary.f32(i32 46, float %562, float %559, float 0x3FEFFEE700000000), !dx.precise !21
  br i1 %556, label %564, label %567
; <label>:564
  %565 = fsub float -0.000000e+00, %558
  %566 = call float @dx.op.tertiary.f32(i32 46, float %565, float %563, float 0x3FF921FB60000000), !dx.precise !21
  br label %569
; <label>:567
  %568 = fmul float %558, %563
  br label %569
; <label>:569
  %570 = phi float [ %566, %564 ], [ %568, %567 ]
  %571 = fcmp olt float %554, 0.000000e+00
  %572 = fsub float -0.000000e+00, %570
  %573 = select i1 %571, float %572, float %570
  %574 = fcmp olt float %547, 0.000000e+00
  br i1 %574, label %575, label %579
; <label>:575
  %576 = fcmp oge float %548, 0.000000e+00
  %577 = select i1 %576, float 0x400921FB60000000, float 0xC00921FB60000000
  %578 = fadd float %577, %573
  br label %579
; <label>:579
  %580 = phi float [ %578, %575 ], [ %573, %569 ]
  %581 = fmul float %580, 0x3FD45F3060000000
  br label %582
; <label>:582
  %583 = phi float [ %552, %550 ], [ %581, %579 ]
  %584 = call float @dx.op.binary.f32(i32 35, float %543, float 0x3EB0C6F7A0000000), !dx.precise !21
  %585 = fdiv float %541, %584
  %586 = fmul float %585, 0x3FA628E860000000
  br label %587
; <label>:587
  %588 = phi float [ %583, %582 ], [ 0.000000e+00, %533 ]
  %589 = phi float [ %586, %582 ], [ 0x3FA628E860000000, %533 ]
  %590 = call float @dx.op.unary.f32(i32 21, float %589), !dx.precise !21
  %591 = fsub float -0.000000e+00, %588
  %592 = call float @dx.op.unary.f32(i32 22, float %591), !dx.precise !21
  %593 = call float @dx.op.unary.f32(i32 22, float %588), !dx.precise !21
  %594 = call float @dx.op.binary.f32(i32 36, float %593, float %592), !dx.precise !21
  %595 = fmul float %594, 0xBFC5555560000000
  %596 = call float @dx.op.tertiary.f32(i32 46, float 5.000000e-01, float %588, float %595), !dx.precise !21
  %597 = call float @dx.op.unary.f32(i32 22, float %596), !dx.precise !21
  %598 = fcmp oge float %597, 1.000000e+00
  %599 = select i1 %598, float 0x3FEFFFFFE0000000, float %597
  %600 = fsub float -0.000000e+00, %541
  %601 = fadd float %541, %543
  %602 = call float @dx.op.tertiary.f32(i32 46, float %590, float %601, float %600), !dx.precise !21
  %603 = fmul float %602, 0x3FEE29AE20000000
  %604 = fmul float %544, %590
  %605 = call float @dx.op.binary.f32(i32 36, float %535, float %536), !dx.precise !21
  %606 = call float @dx.op.binary.f32(i32 36, float %534, float %605), !dx.precise !21
  %607 = call float @dx.op.binary.f32(i32 35, float %535, float %536), !dx.precise !21
  %608 = call float @dx.op.binary.f32(i32 35, float %534, float %607), !dx.precise !21
  %609 = fsub float %608, %606
  %610 = fcmp une float %609, 0.000000e+00
  br i1 %610, label %611, label %652
; <label>:611
  %612 = fsub float %534, %535
  %613 = fsub float %535, %536
  %614 = fcmp oeq float %612, 0.000000e+00
  br i1 %614, label %615, label %618
; <label>:615
  %616 = fcmp olt float %613, 0.000000e+00
  %617 = select i1 %616, float -5.000000e-01, float 5.000000e-01
  br label %647
; <label>:618
  %619 = fdiv float %613, %612
  %620 = call float @dx.op.unary.f32(i32 6, float %619), !dx.precise !21
  %621 = fcmp ogt float %620, 1.000000e+00
  %622 = fdiv float 1.000000e+00, %620
  %623 = select i1 %621, float %622, float %620
  %624 = fmul float %623, %623
  %625 = call float @dx.op.tertiary.f32(i32 46, float %624, float 0x3F9555CBE0000000, float 0xBFB5CB46C0000000), !dx.precise !21
  %626 = call float @dx.op.tertiary.f32(i32 46, float %625, float %624, float 0x3FC70EDC40000000), !dx.precise !21
  %627 = call float @dx.op.tertiary.f32(i32 46, float %626, float %624, float 0xBFD523A080000000), !dx.precise !21
  %628 = call float @dx.op.tertiary.f32(i32 46, float %627, float %624, float 0x3FEFFEE700000000), !dx.precise !21
  br i1 %621, label %629, label %632
; <label>:629
  %630 = fsub float -0.000000e+00, %623
  %631 = call float @dx.op.tertiary.f32(i32 46, float %630, float %628, float 0x3FF921FB60000000), !dx.precise !21
  br label %634
; <label>:632
  %633 = fmul float %623, %628
  br label %634
; <label>:634
  %635 = phi float [ %631, %629 ], [ %633, %632 ]
  %636 = fcmp olt float %619, 0.000000e+00
  %637 = fsub float -0.000000e+00, %635
  %638 = select i1 %636, float %637, float %635
  %639 = fcmp olt float %612, 0.000000e+00
  br i1 %639, label %640, label %644
; <label>:640
  %641 = fcmp oge float %613, 0.000000e+00
  %642 = select i1 %641, float 0x400921FB60000000, float 0xC00921FB60000000
  %643 = fadd float %642, %638
  br label %644
; <label>:644
  %645 = phi float [ %643, %640 ], [ %638, %634 ]
  %646 = fmul float %645, 0x3FD45F3060000000
  br label %647
; <label>:647
  %648 = phi float [ %617, %615 ], [ %646, %644 ]
  %649 = call float @dx.op.binary.f32(i32 35, float %608, float 0x3EB0C6F7A0000000), !dx.precise !21
  %650 = fdiv float %606, %649
  %651 = fmul float %650, 0x3FA628E860000000
  br label %652
; <label>:652
  %653 = phi float [ %648, %647 ], [ 0.000000e+00, %587 ]
  %654 = phi float [ %651, %647 ], [ 0x3FA628E860000000, %587 ]
  %655 = call float @dx.op.unary.f32(i32 21, float %654), !dx.precise !21
  %656 = fsub float -0.000000e+00, %653
  %657 = call float @dx.op.unary.f32(i32 22, float %656), !dx.precise !21
  %658 = call float @dx.op.unary.f32(i32 22, float %653), !dx.precise !21
  %659 = call float @dx.op.binary.f32(i32 36, float %658, float %657), !dx.precise !21
  %660 = fmul float %659, 0xBFC5555560000000
  %661 = call float @dx.op.tertiary.f32(i32 46, float 5.000000e-01, float %653, float %660), !dx.precise !21
  %662 = call float @dx.op.unary.f32(i32 22, float %661), !dx.precise !21
  %663 = fcmp oge float %662, 1.000000e+00
  %664 = select i1 %663, float 0x3FEFFFFFE0000000, float %662
  %665 = fsub float -0.000000e+00, %606
  %666 = fadd float %606, %608
  %667 = call float @dx.op.tertiary.f32(i32 46, float %655, float %666, float %665), !dx.precise !21
  %668 = fmul float %667, 0x3FEE29AE20000000
  %669 = fmul float %609, %655
  %670 = icmp ult i32 %2, 25
  br i1 %670, label %671, label %675
; <label>:671
  %672 = icmp eq i32 %2, 23
  %673 = select i1 %672, float %599, float %664
  %674 = select i1 %672, float %669, float %604
  br label %680
; <label>:675
  %676 = icmp eq i32 %2, 25
  %677 = select i1 %676, float %599, float %664
  %678 = select i1 %676, float %604, float %669
  %679 = select i1 %676, float %668, float %603
  br label %680
; <label>:680
  %681 = phi float [ %673, %671 ], [ %677, %675 ]
  %682 = phi float [ %674, %671 ], [ %678, %675 ]
  %683 = phi float [ %668, %671 ], [ %679, %675 ]
  %684 = fcmp oeq float %683, 0.000000e+00
  br i1 %684, label %769, label %685
; <label>:685
  %686 = fmul float %683, 0x3FF0F97BC0000000
  %687 = fmul float %681, -2.000000e+00
  %688 = call float @dx.op.unary.f32(i32 22, float %687), !dx.precise !21
  %689 = fmul float %688, 1.250000e-01
  %690 = fmul float %681, 2.000000e+00
  %691 = call float @dx.op.unary.f32(i32 22, float %690), !dx.precise !21
  %692 = fmul float %691, 2.500000e-01
  %693 = call float @dx.op.binary.f32(i32 36, float %692, float %689), !dx.precise !21
  %694 = fadd float %681, %693
  %695 = call float @dx.op.unary.f32(i32 29, float %694), !dx.precise !21
  %696 = fsub float %694, %695
  %697 = call float @dx.op.unary.f32(i32 26, float %696), !dx.precise !21
  %698 = fsub float %696, %697
  %699 = fmul float %698, 0x401921FB60000000
  %700 = call float @dx.op.unary.f32(i32 6, float %698), !dx.precise !21
  %701 = fcmp oeq float %700, 5.000000e-01
  br i1 %701, label %704, label %702
; <label>:702
  %703 = call float @dx.op.unary.f32(i32 13, float %699), !dx.precise !21
  br label %704
; <label>:704
  %705 = phi float [ %703, %702 ], [ 0.000000e+00, %685 ]
  %706 = fcmp oeq float %700, 2.500000e-01
  br i1 %706, label %709, label %707
; <label>:707
  %708 = call float @dx.op.unary.f32(i32 12, float %699), !dx.precise !21
  br label %709
; <label>:709
  %710 = phi float [ %708, %707 ], [ 0.000000e+00, %704 ]
  %711 = call float @dx.op.binary.f32(i32 35, float %686, float 0x3EB0C6F7A0000000), !dx.precise !21
  %712 = fdiv float 1.000000e+00, %711
  %713 = fsub float -0.000000e+00, %682
  %714 = call float @dx.op.tertiary.f32(i32 46, float %713, float %712, float 1.000000e+00), !dx.precise !21
  %715 = fmul float %714, 0x3FA628E860000000
  %716 = call float @dx.op.unary.f32(i32 21, float %715), !dx.precise !21
  %717 = call float @dx.op.unary.f32(i32 6, float %710), !dx.precise !21
  %718 = fcmp olt float %717, 0x3EB0C6F7A0000000
  %719 = fcmp olt float %710, 0.000000e+00
  %720 = select i1 %719, float 0xBEB0C6F7A0000000, float 0x3EB0C6F7A0000000
  %721 = select i1 %718, float %720, float %710
  %722 = fdiv float %705, %721
  %723 = call float @dx.op.unary.f32(i32 6, float %722), !dx.precise !21
  %724 = fcmp olt float %723, 0x3EB0C6F7A0000000
  %725 = fcmp olt float %722, 0.000000e+00
  %726 = select i1 %725, float 0xBEB0C6F7A0000000, float 0x3EB0C6F7A0000000
  %727 = select i1 %724, float %726, float %722
  %728 = fmul float %681, 6.000000e+00
  %729 = fcmp ugt float %728, 1.000000e+00
  br i1 %729, label %733, label %730
; <label>:730
  %731 = fadd float %722, 1.000000e+00
  %732 = fdiv float %722, %731
  br label %755
; <label>:733
  %734 = fcmp ugt float %728, 2.000000e+00
  br i1 %734, label %739, label %735
; <label>:735
  %736 = fadd float %722, 1.000000e+00
  %737 = fdiv float 1.000000e+00, %727
  %738 = fmul float %736, %737
  br label %755
; <label>:739
  %740 = fcmp ugt float %728, 3.000000e+00
  br i1 %740, label %743, label %741
; <label>:741
  %742 = fadd float %722, 1.000000e+00
  br label %755
; <label>:743
  %744 = fcmp ugt float %728, 4.000000e+00
  br i1 %744, label %748, label %745
; <label>:745
  %746 = fadd float %722, 1.000000e+00
  %747 = fdiv float 1.000000e+00, %746
  br label %755
; <label>:748
  %749 = fcmp ugt float %728, 5.000000e+00
  br i1 %749, label %753, label %750
; <label>:750
  %751 = fsub float -0.000000e+00, %727
  %752 = fdiv float 1.000000e+00, %751
  br label %755
; <label>:753
  %754 = fsub float -0.000000e+00, %722
  br label %755
; <label>:755
  %756 = phi float [ 1.000000e+00, %730 ], [ %738, %735 ], [ 0.000000e+00, %741 ], [ 0.000000e+00, %745 ], [ %752, %750 ], [ 1.000000e+00, %753 ]
  %757 = phi float [ %732, %730 ], [ 1.000000e+00, %735 ], [ 1.000000e+00, %741 ], [ %747, %745 ], [ 0.000000e+00, %750 ], [ 0.000000e+00, %753 ]
  %758 = phi float [ 0.000000e+00, %730 ], [ 0.000000e+00, %735 ], [ %742, %741 ], [ 1.000000e+00, %745 ], [ 1.000000e+00, %750 ], [ %754, %753 ]
  %759 = fsub float %686, %682
  %760 = call float @dx.op.tertiary.f32(i32 46, float 2.000000e+00, float %716, float -1.000000e+00), !dx.precise !21
  %761 = call float @dx.op.binary.f32(i32 35, float %760, float 0x3EB0C6F7A0000000), !dx.precise !21
  %762 = fdiv float 1.000000e+00, %761
  %763 = fmul float %759, %762
  %764 = fdiv float 1.000000e+00, %716
  %765 = fmul float %682, %764
  %766 = call float @dx.op.tertiary.f32(i32 46, float %756, float %765, float %763), !dx.precise !21
  %767 = call float @dx.op.tertiary.f32(i32 46, float %757, float %765, float %763), !dx.precise !21
  %768 = call float @dx.op.tertiary.f32(i32 46, float %758, float %765, float %763), !dx.precise !21
  br label %769
; <label>:769
  %770 = phi float [ %766, %755 ], [ 0.000000e+00, %680 ]
  %771 = phi float [ %767, %755 ], [ 0.000000e+00, %680 ]
  %772 = phi float [ %768, %755 ], [ 0.000000e+00, %680 ]
  %773 = call float @dx.op.unary.f32(i32 7, float %770), !dx.precise !21
  %774 = call float @dx.op.unary.f32(i32 7, float %771), !dx.precise !21
  %775 = call float @dx.op.unary.f32(i32 7, float %772), !dx.precise !21
  %776 = fsub float %36, %534
  %777 = fsub float %47, %535
  %778 = fsub float %58, %536
  %779 = fadd float %776, %773
  %780 = fadd float %777, %774
  %781 = fadd float %778, %775
  br label %782
; <label>:782
  %783 = phi float [ %69, %68 ], [ %76, %72 ], [ %109, %81 ], [ %124, %114 ], [ %135, %127 ], [ %143, %142 ], [ %173, %148 ], [ %203, %178 ], [ %210, %206 ], [ %223, %215 ], [ %265, %243 ], [ %302, %268 ], [ %348, %311 ], [ %402, %353 ], [ %415, %405 ], [ %436, %420 ], [ %451, %441 ], [ %460, %456 ], [ %485, %463 ], [ %499, %492 ], [ %530, %502 ], [ %779, %769 ], [ %7, %64 ]
  %784 = phi float [ %70, %68 ], [ %77, %72 ], [ %110, %81 ], [ %125, %114 ], [ %136, %127 ], [ %144, %142 ], [ %174, %148 ], [ %204, %178 ], [ %211, %206 ], [ %224, %215 ], [ %266, %243 ], [ %303, %268 ], [ %349, %311 ], [ %403, %353 ], [ %416, %405 ], [ %437, %420 ], [ %452, %441 ], [ %461, %456 ], [ %486, %463 ], [ %500, %492 ], [ %531, %502 ], [ %780, %769 ], [ %8, %64 ]
  %785 = phi float [ %71, %68 ], [ %78, %72 ], [ %111, %81 ], [ %126, %114 ], [ %137, %127 ], [ %145, %142 ], [ %175, %148 ], [ %205, %178 ], [ %212, %206 ], [ %225, %215 ], [ %267, %243 ], [ %304, %268 ], [ %350, %311 ], [ %404, %353 ], [ %417, %405 ], [ %438, %420 ], [ %453, %441 ], [ %462, %456 ], [ %487, %463 ], [ %501, %492 ], [ %532, %502 ], [ %781, %769 ], [ %9, %64 ]
  %786 = fsub float %783, %36
  %787 = fsub float %784, %47
  %788 = fsub float %785, %58
  %789 = call float @dx.op.tertiary.f32(i32 46, float %786, float %3, float %36), !dx.precise !21
  %790 = call float @dx.op.tertiary.f32(i32 46, float %787, float %3, float %47), !dx.precise !21
  %791 = call float @dx.op.tertiary.f32(i32 46, float %788, float %3, float %58), !dx.precise !21
  %792 = extractvalue %dx.types.CBufRet.f32 %10, 0
  %793 = call float @dx.op.unary.f32(i32 26, float %792), !dx.precise !21
  %794 = fptosi float %793 to i32
  %795 = icmp eq i32 %794, 4
  br i1 %795, label %796, label %800
; <label>:796
  %797 = call float @dx.op.unary.f32(i32 7, float %789), !dx.precise !21
  %798 = call float @dx.op.unary.f32(i32 7, float %790), !dx.precise !21
  %799 = call float @dx.op.unary.f32(i32 7, float %791), !dx.precise !21
  br label %800
; <label>:800
  %801 = phi float [ %797, %796 ], [ %789, %782 ]
  %802 = phi float [ %798, %796 ], [ %790, %782 ]
  %803 = phi float [ %799, %796 ], [ %791, %782 ]
  %804 = call float @dx.op.unary.f32(i32 6, float %801), !dx.precise !21
  %805 = fcmp ugt float %804, 0.000000e+00
  br i1 %805, label %806, label %813
; <label>:806
  %807 = call float @dx.op.unary.f32(i32 23, float %804), !dx.precise !21
  %808 = fmul float %807, 0x4003333340000000
  %809 = call float @dx.op.unary.f32(i32 21, float %808), !dx.precise !21
  %810 = fcmp olt float %801, 0.000000e+00
  %811 = fsub float -0.000000e+00, %809
  %812 = select i1 %810, float %811, float %809
  br label %813
; <label>:813
  %814 = phi float [ %812, %806 ], [ 0.000000e+00, %800 ]
  %815 = call float @dx.op.unary.f32(i32 6, float %802), !dx.precise !21
  %816 = fcmp ugt float %815, 0.000000e+00
  br i1 %816, label %817, label %824
; <label>:817
  %818 = call float @dx.op.unary.f32(i32 23, float %815), !dx.precise !21
  %819 = fmul float %818, 0x4003333340000000
  %820 = call float @dx.op.unary.f32(i32 21, float %819), !dx.precise !21
  %821 = fcmp olt float %802, 0.000000e+00
  %822 = fsub float -0.000000e+00, %820
  %823 = select i1 %821, float %822, float %820
  br label %824
; <label>:824
  %825 = phi float [ %823, %817 ], [ 0.000000e+00, %813 ]
  %826 = call float @dx.op.unary.f32(i32 6, float %803), !dx.precise !21
  %827 = fcmp ugt float %826, 0.000000e+00
  br i1 %827, label %828, label %835
; <label>:828
  %829 = call float @dx.op.unary.f32(i32 23, float %826), !dx.precise !21
  %830 = fmul float %829, 0x4003333340000000
  %831 = call float @dx.op.unary.f32(i32 21, float %830), !dx.precise !21
  %832 = fcmp olt float %803, 0.000000e+00
  %833 = fsub float -0.000000e+00, %831
  %834 = select i1 %832, float %833, float %831
  br label %835
; <label>:835
  %836 = phi float [ %834, %828 ], [ 0.000000e+00, %824 ]
  %837 = fmul float %13, %814
  %838 = fmul float %13, %825
  %839 = fmul float %13, %836
  %840 = fmul float %837, 0x3FE39E7E60000000
  %841 = call float @dx.op.tertiary.f32(i32 46, float 0x3FD5BABF40000000, float %838, float %840), !dx.precise !21
  %842 = call float @dx.op.tertiary.f32(i32 46, float 0x3FA8421D80000000, float %839, float %841), !dx.precise !21
  %843 = fmul float %837, 0x3FB1F83740000000
  %844 = call float @dx.op.tertiary.f32(i32 46, float 0x3FED52C560000000, float %838, float %843), !dx.precise !21
  %845 = call float @dx.op.tertiary.f32(i32 46, float 0x3F8B8CF180000000, float %839, float %844), !dx.precise !21
  %846 = fmul float %837, 0x3F951C4100000000
  %847 = call float @dx.op.tertiary.f32(i32 46, float 0x3FBC0CC3E0000000, float %838, float %846), !dx.precise !21
  %848 = call float @dx.op.tertiary.f32(i32 46, float 0x3FEBD58560000000, float %839, float %847), !dx.precise !21
  call void @dx.op.storeOutput.f32(i32 5, i32 0, i32 0, i8 0, float %842)
  call void @dx.op.storeOutput.f32(i32 5, i32 0, i32 0, i8 1, float %845)
  call void @dx.op.storeOutput.f32(i32 5, i32 0, i32 0, i8 2, float %848)
  call void @dx.op.storeOutput.f32(i32 5, i32 0, i32 0, i8 3, float 1.000000e+00)
  ret void
}
