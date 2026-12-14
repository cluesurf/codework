~ "code.ua" ~ ParseMatrices MultiplyMatrices

args ← ↘1 &args
idx ← ⊗ □"--iterations" args
iters ← ⨬(1|↥1 ⋕ ⊔ ⊡(+1 idx) args) <⧻args +1 idx
pos ← ▽ ¬ ↥ (= idx ⇡⧻args) (= (+1 idx) ⇡⧻args) args
inputPath ← ⊔ ⊢ pos

raw ← &fras inputPath
data ← ParseMatrices raw
lines ← ⍥(◌ MultiplyMatrices data) iters []
≡(&p ⊔) lines
