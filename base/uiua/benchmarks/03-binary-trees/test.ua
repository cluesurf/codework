~ "code.ua" ~ RunBinaryTrees

args ← ↘1 &args
idx ← ⊗ □"--iterations" args
iters ← ⨬(1|↥1 ⋕ ⊔ ⊡(+1 idx) args) <⧻args +1 idx
pos ← ▽ ¬ ↥ (= idx ⇡⧻args) (= (+1 idx) ⇡⧻args) args
maxDepth ← ⨬(14|⋕ ⊔ ⊢ pos) >0 ⧻ pos

lines ← ⍥(◌ RunBinaryTrees maxDepth) iters []
≡(&p ⊔) lines
