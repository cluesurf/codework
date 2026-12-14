# Exported BQN symbol inspected by bqnlsp for hover signatures and go-to-definition
# Run `bqnlsp` in an LSP-capable editor to inspect Greet and jump to its binding
Greet ⇐ {
  "Hello, " ∾ 𝕩 ∾ "!"
}

message ← Greet "Ada"   # "Hello, Ada!"
message
