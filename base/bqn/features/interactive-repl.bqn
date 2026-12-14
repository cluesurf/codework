# Evaluate persistent interactive expressions with BQN's stateful •ReBQN REPL
repl ← •ReBQN { repl ⇐ "strict" }

Repl "x ← 21"
result ← Repl "x × 2"   # 42
result
