# Stack arguments are passed by value; transforming a copy leaves the caller binding intact.
AddTenLocally ← |1.1 +10

Price ← 50
Updated ← AddTenLocally Price
ZeroCase ← AddTenLocally 0

⍤ "returned copy should be 60" =60 Updated
⍤ "caller Price remains 50" =50 Price
⍤ "zero input returns 10" =10 ZeroCase
&p [Updated Price ZeroCase]
