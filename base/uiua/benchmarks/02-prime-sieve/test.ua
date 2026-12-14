~ "code.ua" ~ SievePrimes

args ← ↘1 &args
idx ← ⊗ □"--iterations" args
iters ← ⨬(1|↥1 ⋕ ⊔ ⊡(+1 idx) args) <⧻args +1 idx
pos ← ▽ ¬ ↥ (= idx ⇡⧻args) (= (+1 idx) ⇡⧻args) args
limit ← ⨬(1000000|⋕ ⊔ ⊢ pos) >0 ⧻ pos

res ← ⍥(◌ SievePrimes limit) iters [0 0 0]
&p $"_ _ _" ⊡0 res ⊡1 res ⊡2 res
