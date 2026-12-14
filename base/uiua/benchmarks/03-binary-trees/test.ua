~ "code.ua" ~ RunBinaryTrees

Args ← ↘1 &args
Idx ← ⊗ □"--iterations" Args
Iters ← ⨬(1|↥1 ⋕ °□ ⊡(+1 Idx) Args) <⧻Args +1 Idx
Pos ← ▽ ¬ ↥ (= Idx ⇡⧻Args) (= (+1 Idx) ⇡⧻Args) Args
MaxDepth ← ⨬(14|⋕ °□ ⊢ Pos) >0 ⧻ Pos

Lines ← ⍥(◌ RunBinaryTrees MaxDepth) Iters []
≡(&p °□) Lines
