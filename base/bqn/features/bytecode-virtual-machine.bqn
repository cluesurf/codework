# BQN compiles source to portable bytecode executed on the BQN stack VM
# Every BQN script runs on the managed bytecode VM across C, JS, and Wasm hosts
Greet ← { "Hello, " ∾ 𝕩 ∾ "!" }
•Out Greet "Ada"
