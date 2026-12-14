# Switch (⨬) evaluates directly to a string value with no mutable temporary.
Parity ← |1.1 ⨬("even"|"odd") ◿2

EvenLabel ← Parity 4
OddLabel ← Parity 7
⍤ "4 should be even" ≍ "even" EvenLabel
⍤ "7 should be odd" ≍ "odd" OddLabel
&p $"4 -> _, 7 -> _" EvenLabel OddLabel
