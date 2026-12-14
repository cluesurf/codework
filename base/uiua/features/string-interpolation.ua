# Format strings ($"_") interpolate stack values into _ placeholders in order.
FormatStatus ← |2.1 $"Hello, _ (_ unread)"

Banner ← FormatStatus "Ada" 3
⍤ "unexpected status text" ≍ "Hello, Ada (3 unread)" Banner
&p Banner
