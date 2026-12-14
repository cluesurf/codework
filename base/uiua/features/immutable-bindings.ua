# Bindings in Uiua cannot be mutated in place once bound.
Port ← 8080
NextPort ← +1 Port

# Attempting to reassign `Port` in place is not supported; values are immutable.
# Re-declaring `Port ← 9090` in the same scope triggers a duplicate-binding error.
⍤ "expected 8081" =8081 NextPort
&p [Port NextPort]
