// Separate brightness algorithm and explicit 4x4 tiling + vectorization schedule
#map = affine_map<(y, x) -> (y, x)>
module attributes {transform.with_named_sequence} {
  func.func @bright(%in: tensor<16x16xf32>, %out: tensor<16x16xf32>) -> tensor<16x16xf32> {
    %c2 = arith.constant 2.0 : f32
    %res = linalg.generic {indexing_maps = [#map, #map], iterator_types = ["parallel", "parallel"]}
        ins(%in : tensor<16x16xf32>) outs(%out : tensor<16x16xf32>) {
      ^bb0(%v: f32, %acc: f32):
        %scaled = arith.mulf %v, %c2 : f32
        linalg.yield %scaled : f32
    } -> tensor<16x16xf32>
    return %res : tensor<16x16xf32>
  }
  transform.named_sequence @__transform_main(%root: !transform.any_op) {
    %op = transform.structured.match ops{["linalg.generic"]} in %root : (!transform.any_op) -> !transform.any_op
    %tiled, %l0, %l1 = transform.structured.tile_using_for %op tile_sizes [4, 4] : (!transform.any_op) -> (!transform.any_op, !transform.any_op, !transform.any_op)
    transform.structured.vectorize %tiled vector_sizes [1, 4] : !transform.any_op
    transform.yield
  }
}
