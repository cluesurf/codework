⍝ Execute plain source directly with zero prior compile or link step:
⍝   apl --OFF --silent -f hello.apl
target ← 'Ada'
message ← 'Hello, ', target, '!'

⎕ ← message   ⍝ emits 'Hello, Ada!' with 0 build artifacts on disk
