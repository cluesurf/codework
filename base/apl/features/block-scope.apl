⍝ Inner dfns localize assignments strictly to their curly-brace block.
BlockScopeDemo ← {
  total ← 10
  innerTotal ← {
    total ← 25
    total
  } 0
  innerTotal total
}

result ← BlockScopeDemo 0   ⍝ 25 10
