⍝ 08-image-processing in BasedPL (array stencils, Gaussian 5x5, Sobel 3x3)

FormatFixed4 ← {
  scaled ← ⌊ 0.5 + 10000.0 × ⍵
  whole ← ⌊ scaled ÷ 10000ₓ
  frac ← 10000ₓ | scaled
  fraw ← •fmt_int frac
  fpad ← ((0ₓ ⌈ 4ₓ - ≢ fraw) ρ "0") , fraw
  (•fmt_int whole) , "." , fpad
}

ParseP6Header ← {
  raw ← ⍵
  n ← ≢ raw
  tokens ← []
  i ← 0ₓ
  {
    (4ₓ ≤ ≢ tokens) ∨ (i ≥ n) : 0ₓ
    {
      (i < n) ∧ ((i ⌷ raw) ∈ [32ₓ 9ₓ 10ₓ 13ₓ]) : { i ↩ i + 1ₓ ◇ ∇ 0ₓ } 0ₓ
    } 0ₓ
    (i < n) ∧ ((i ⌷ raw) = 35ₓ) : {
      { (i < n) ∧ ((i ⌷ raw) ≠ 10ₓ) : { i ↩ i + 1ₓ ◇ ∇ 0ₓ } 0ₓ } 0ₓ
      ∇ 0ₓ
    } 0ₓ
    start ← i
    {
      (i < n) ∧ (~ ((i ⌷ raw) ∈ [32ₓ 9ₓ 10ₓ 13ₓ 35ₓ])) : { i ↩ i + 1ₓ ◇ ∇ 0ₓ } 0ₓ
    } 0ₓ
    (i > start) : { tokens ↩ tokens , [•bytes_to_str (start + ι (i - start)) ⌷ raw] } 0ₓ
    ∇ 0ₓ
  } 0ₓ
  [(•parse_int (1 ⌷ tokens)) (•parse_int (2 ⌷ tokens)) (i + 1ₓ)]
}

ClampPad ← {
  pad ← ⍺
  mat ← ⍵
  h ← 0 ⌷ ρ mat
  w ← 1 ⌷ ρ mat
  rows ← (0ₓ ⌈ (¯1 + h) ⌊ ((ι (h + 2ₓ × pad)) - pad))
  cols ← (0ₓ ⌈ (¯1 + w) ⌊ ((ι (w + 2ₓ × pad)) - pad))
  rows ⌷ (⍉ (cols ⌷ (⍉ mat)))
}

ProcessImage ← {
  raw ← 0 ⌷ ⍵
  out_w ← 1 ⌷ ⍵
  out_h ← 2 ⌷ ⍵

  header ← ParseP6Header raw
  in_w ← 0 ⌷ header
  in_h ← 1 ⌷ header
  offset ← 2 ⌷ header

  rgb ← [in_h in_w 3ₓ] ρ ((offset + ι (in_h × in_w × 3ₓ)) ⌷ raw)
  gray ← rgb +.× [0.299 0.587 0.114]

  sy ← { out_h > 1ₓ : (ι out_h) × (in_h - 1ₓ) ÷ (out_h - 1ₓ) ◇ out_h ρ 0.0 } 0ₓ
  sx ← { out_w > 1ₓ : (ι out_w) × (in_w - 1ₓ) ÷ (out_w - 1ₓ) ◇ out_w ρ 0.0 } 0ₓ
  y0 ← ⌊ sy
  y1 ← (in_h - 1ₓ) ⌊ (y0 + 1ₓ)
  fy ← sy - y0
  x0 ← ⌊ sx
  x1 ← (in_w - 1ₓ) ⌊ (x0 + 1ₓ)
  fx ← sx - x0

  resized ← [out_h out_w] ρ ,/ {
    dy ← ⍵
    ry0 ← dy ⌷ y0
    ry1 ← dy ⌷ y1
    rfy ← dy ⌷ fy
    {
      dx ← ⍵
      cx0 ← dx ⌷ x0
      cx1 ← dx ⌷ x1
      cfx ← dx ⌷ fx
      top ← (([ry0 cx0] ⌷ gray) × (1.0 - cfx)) + (([ry0 cx1] ⌷ gray) × cfx)
      bot ← (([ry1 cx0] ⌷ gray) × (1.0 - cfx)) + (([ry1 cx1] ⌷ gray) × cfx)
      (top × (1.0 - rfy)) + (bot × rfy)
    }¨ ι out_w
  }¨ ι out_h

  w5 ← [1.0 4.0 6.0 4.0 1.0]
  kernel5 ← (w5 ⊗ × w5) ÷ 256.0
  padded5 ← 2ₓ ClampPad resized
  windows5 ← [5ₓ 5ₓ] ↕ padded5
  blurred ← { +/ , ⍵ × kernel5 }¨ windows5

  kx ← [¯1.0 0.0 1.0 ◇ ¯2.0 0.0 2.0 ◇ ¯1.0 0.0 1.0]
  ky ← [¯1.0 ¯2.0 ¯1.0 ◇ 0.0 0.0 0.0 ◇ 1.0 2.0 1.0]
  padded3 ← 1ₓ ClampPad blurred
  windows3 ← [3ₓ 3ₓ] ↕ padded3
  mags ← {
    gx ← +/ , ⍵ × kx
    gy ← +/ , ⍵ × ky
    √ ((gx × gx) + (gy × gy))
  }¨ windows3

  flat ← , mags
  min_mag ← ⌊/ flat
  max_mag ← ⌈/ flat
  span ← max_mag - min_mag
  pixels ← {
    span < 1E¯12 : (≢ flat) ρ 0ₓ
    0ₓ ⌈ 255ₓ ⌊ ⌊ (((flat - min_mag) × 255.0 ÷ span) + 0.5)
  } 0ₓ

  header_bytes ← •str.bytes ("P5\n" , (•fmt_int out_w) , " " , (•fmt_int out_h) , "\n255\n")
  pgm_bytes ← header_bytes , pixels
  pixel_sum ← +/ pixels
  mean ← pixel_sum ÷ (≢ pixels)
  [pgm_bytes (⌊/ pixels) (⌈/ pixels) mean pixel_sum]
}
