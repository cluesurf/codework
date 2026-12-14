⍝ Fixed-width integer suffixes pin storage width across platforms
small ← 127ₓ₁
port ← 65535ᵤ₂
counter ← 1000000000000ₓ₈

sizes ← [(•byte_size small) (•byte_size port) (•byte_size counter)]
•print sizes  ⍝ [1 2 8]
