; Target NEON vector add lowering directly to a single fadd.4s instruction
target triple = "aarch64-unknown-linux-gnu"

define <4 x float> @addFourF32(<4 x float> %a, <4 x float> %b) #0 {
entry:
  %sum = fadd <4 x float> %a, %b
  ret <4 x float> %sum
}

define <4 x float> @runSample() {
entry:
  %res = call <4 x float> @addFourF32(<4 x float> <float 1.0, float 2.0, float 3.0, float 4.0>, <4 x float> <float 10.0, float 20.0, float 30.0, float 40.0>)
  ret <4 x float> %res
}

attributes #0 = { "target-features"="+neon" }
