⍝ Reshape (⍴) constructs arrays of any target shape in row-major order.
flat ← 1 2 3 4 5 6

wide ← 2 3 ⍴ flat       ⍝ 2x3 matrix: 1 2 3 / 4 5 6
tall ← 3 2 ⍴ flat       ⍝ 3x2 matrix: 1 2 / 3 4 / 5 6
shapes ← (⍴ wide) (⍴ tall)
