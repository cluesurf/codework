~ "code.ua" ~ Greet

Args ← ↘1 &args
Idx ← ⊗ □"--iterations" Args
Iters ← ⨬(1|↥1 ⋕ °□ ⊡(+1 Idx) Args) <⧻Args +1 Idx
Res ← ⍥(Greet ◌) Iters ""
&p Res
