# Consecutive $ lines form a multiline string preserving embedded line breaks.
Address ← $ Line 1
          $ Line 2

Lines ← ⊜□ ≠@\n . Address
LineCount ← ⧻ Lines
⍤ "expected 2 lines" =2 LineCount
&p Address
&p LineCount
