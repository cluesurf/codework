⍝ ⎕NA binds an external C shared-library symbol across the FFI boundary.
'I4 libc.so.6|abs I4' ⎕NA 'c_abs'

r1 ← c_abs ¯42   ⍝ 42
r2 ← c_abs 17    ⍝ 17
ok ← (r1 = 42) ∧ (r2 = 17)
