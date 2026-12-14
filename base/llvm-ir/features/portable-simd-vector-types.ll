; Portable 4-lane 32-bit float SIMD vector addition
define <4 x float> @addVec4(<4 x float> %a, <4 x float> %b) {
entry:
  %sum = fadd <4 x float> %a, %b
  ret <4 x float> %sum
}

define <4 x float> @runAddVec4() {
entry:
  %res = call <4 x float> @addVec4(<4 x float> <float 1.0, float 2.0, float 3.0, float 4.0>, <4 x float> <float 5.0, float 6.0, float 7.0, float 8.0>)
  ret <4 x float> %res
}
