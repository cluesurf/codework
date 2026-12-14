|| Constructor patterns dispatch on the active variant and unpack its fields
shape ::= Circle num | Rect num num

area :: shape -> num
area (Circle r) = pi * r * r
area (Rect w h) = w * h

samples :: [num]
samples = [area (Circle 2.0), area (Rect 3.0 4.0)]
