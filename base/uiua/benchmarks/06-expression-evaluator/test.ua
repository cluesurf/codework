~ "code.ua" ~ EvaluateLines

Args ← ↘1 &args
Idx ← ⊗ □"--iterations" Args
Iters ← ⨬(1|↥1 ⋕ °□ ⊡(+1 Idx) Args) <⧻Args +1 Idx
Pos ← ▽ ¬ ↥ (= Idx ⇡⧻Args) (= (+1 Idx) ⇡⧻Args) Args
InputPath ← °□ ⊢ Pos

Raw ← &fras InputPath
Lines ← ⍥(◌ EvaluateLines Raw) Iters []
≡(&p °□) Lines
