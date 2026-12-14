# Exported namespace fields cannot be modified from outside their defining scope
config ← {
  port ⇐ 8080
}

nextPort ← config.port + 1   # 8081

# Attempting to assign to config.port is rejected at compile time
rejected ← { 𝕤 ⋄ •BQN "config ← { port ⇐ 8080 } ⋄ config.port ↩ 9090" }⎊{"immutable"} @
⟨nextPort, rejected⟩
