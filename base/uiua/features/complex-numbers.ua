# Complex (ℂ imag real) constructs native complex numbers supporting arithmetic and magnitude.
First ← ℂ 4 3
Second ← ℂ ¯2 1

Sum ← + First Second
Product ← × First Second
Magnitude ← ⌵ First

⍤ "sum should be 4+2i" = (ℂ 2 4) Sum
⍤ "product should be 11-2i" = (ℂ ¯2 11) Product
⍤ "magnitude should be 5" =5 Magnitude
&p {Sum Product Magnitude}
