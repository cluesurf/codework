⍝ 03-matrix-multiply-tiled in BasedPL (tiled C = A × B over square tiles)

TiledMatrixMultiply ← {
  tile ← 0 ⌷ ⍵
  matrix_a ← 1 ⌷ ⍵
  matrix_b ← 2 ⌷ ⍵
  dimension ← 0 ⌷ ρ matrix_a

  tiles ← ⌈ dimension ÷ tile
  padded_dim ← tiles × tile
  pad_a ← [padded_dim padded_dim] ↑ matrix_a
  pad_b ← [padded_dim padded_dim] ↑ matrix_b

  blocks_a ← [tiles tile tiles tile] ρ pad_a
  blocks_b ← [tiles tile tiles tile] ρ pad_b

  result ← [padded_dim padded_dim] ρ 0.0
  {
    ti ← ⍵
    row_range ← (ti × tile) + ι tile
    {
      tj ← ⍵
      col_range ← (tj × tile) + ι tile
      acc ← [tile tile] ρ 0.0
      {
        tk ← ⍵
        k_range ← (tk × tile) + ι tile
        tile_a ← row_range ⌷ (⍉ (k_range ⌷ (⍉ pad_a)))
        tile_b ← k_range ⌷ (⍉ (col_range ⌷ (⍉ pad_b)))
        acc ↩ acc + (tile_a +.× tile_b)
      }¨ ι tiles
      result ↩ acc @ ([row_range col_range] ⌷) result
    }¨ ι tiles
  }¨ ι tiles

  [dimension dimension] ↑ result
}
