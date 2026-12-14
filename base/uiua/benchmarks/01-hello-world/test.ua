~ "code.ua" ~ Greet

args ← ↘1 &args
idx ← ⊗ □"--iterations" args
iters ← ⨬(1|↥1 ⋕ ⊔ ⊡(+1 idx) args) <⧻args +1 idx
res ← ⍥(◌ Greet) iters ""
&p res
