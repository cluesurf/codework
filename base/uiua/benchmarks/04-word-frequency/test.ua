~ "code.ua" ~ CountWords

args ← ↘1 &args
idx ← ⊗ □"--iterations" args
iters ← ⨬(1|↥1 ⋕ ⊔ ⊡(+1 idx) args) <⧻args +1 idx
pos ← ▽ ¬ ↥ (= idx ⇡⧻args) (= (+1 idx) ⇡⧻args) args
inputPath ← ⊔ ⊢ pos
topN ← ⨬(10|⋕ ⊔ ⊡1 pos) >1 ⧻ pos

raw ← &fras inputPath
lines ← ⍥(◌ CountWords topN raw) iters []
≡(&p ⊔) lines
