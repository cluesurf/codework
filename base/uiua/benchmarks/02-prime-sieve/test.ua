~ "code.ua" ~ SievePrimes

Args ← ↘1 &args
Idx ← ⊗ □"--iterations" Args
Iters ← ⨬(1|↥1 ⋕ °□ ⊡(+1 Idx) Args) <⧻Args +1 Idx
Pos ← ▽ ¬ ↥ (= Idx ⇡⧻Args) (= (+1 Idx) ⇡⧻Args) Args
Limit ← ⨬(1000000|⋕ °□ ⊢ Pos) >0 ⧻ Pos

Res ← ⍥(SievePrimes Limit ◌) Iters [0 0 0]
&p $"_ _ _" ⊡0 Res ⊡1 Res ⊡2 Res
