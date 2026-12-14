# Match (≍) recursively compares nested boxed values by structure rather than identity.
Node ← |2.1 ⊂ ∩□

Left ← Node "a" [1 2]
Right ← Node "a" [1 2]
Other ← Node "a" [1 3]

⍤ "identical structures should match" ≍ Left Right
⍤ "differing elements should not match" ¬ ≍ Left Other
&p [≍ Left Right ≍ Left Other]
