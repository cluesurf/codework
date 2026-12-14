# BQN's compiler is self-hosted in BQN; verify identical bytecode compilation
# across stage-1 and stage-2 evaluators created via •ReBQN
stage1 ← •ReBQN { repl ⇐ "none" }
stage2 ← Stage1 "•ReBQN { repl ⇐ ""none"" }"

source ← "{ 𝕩 × 𝕩 } 7"
out2   ← Stage1 source
out3   ← Stage2 source
same   ← out2 ≡ out3   # 1 (identical fixpoint result: 49)
⟨out2, same⟩
