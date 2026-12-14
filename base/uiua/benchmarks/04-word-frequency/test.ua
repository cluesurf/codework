~ "code.ua" ~ CountWords

Args ← ↘1 &args
Idx ← ⊗ □"--iterations" Args
Iters ← ⨬(1|↥1 ⋕ °□ ⊡(+1 Idx) Args) <⧻Args +1 Idx
Pos ← ▽ ¬ ↥ (= Idx ⇡⧻Args) (= (+1 Idx) ⇡⧻Args) Args
InputPath ← °□ ⊢ Pos
TopN ← ⨬(10|⋕ °□ ⊡1 Pos) >1 ⧻ Pos

Raw ← &fras InputPath
Lines ← ⍥(CountWords TopN Raw ◌) Iters []
≡(&p °□) Lines
