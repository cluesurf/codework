⍝ Built-in ⎕PROFILE captures CPU hotspots without external instrumentation.
Fib ← {⍵ ≤ 1 : ⍵ ⋄ (∇ ⍵ - 1) + (∇ ⍵ - 2)}

_ ← ⎕PROFILE 'start' 'CPU'
value ← Fib 30
_ ← ⎕PROFILE 'stop'
profileData ← ⎕PROFILE 'data'
