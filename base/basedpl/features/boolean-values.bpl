⍝ Distinct boolean values with NOT (~), AND (∧), and OR (∨)
is_ready ← •true
has_error ← •false

and_check ← is_ready ∧ ~ has_error
or_check ← (~ is_ready) ∨ has_error
int_is_bool ← •is_bool 1ₓ

•print [and_check or_check int_is_bool]  ⍝ [•true •false •false]
