# Workaround: Uiua represents booleans as numeric 0 and 1 (type 1 == 0, same as numbers),
# using not (¬), min/and (↧), and max/or (↥) for boolean logic.
IsReady ← 1
HasError ← 0

ReadyOk ← ↧ IsReady ¬HasError
AnyError ← ↥ ¬IsReady HasError
CompareOr ← ↥ 0 >5 3

⍤ "1 && !0 should be 1" =1 ReadyOk
⍤ "!1 || 0 should be 0" =0 AnyError
⍤ "0 || (3 > 5) should be 0" =0 CompareOr
⍤ "truth values share numeric type tag 0" = (type 1) (type 42)
&p [ReadyOk AnyError CompareOr]
