~ "code.ua" ~ EvaluateLines

args ← ↘1 &args
idx ← ⊗ □"--iterations" args
iters ← ⨬(1|↥1 ⋕ ⊔ ⊡(+1 idx) args) <⧻args +1 idx
pos ← ▽ ¬ ↥ (= idx ⇡⧻args) (= (+1 idx) ⇡⧻args) args
inputPath ← ⊔ ⊢ pos

raw ← &fras inputPath
lines ← ⍥(◌ EvaluateLines raw) iters []
≡(&p ⊔) lines
