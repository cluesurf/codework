// CSR sparse 4x4 matrix reduction visiting only stored nonzero coordinates
#CSR = #sparse_tensor.encoding<{ map = (d0, d1) -> (d0 : dense, d1 : compressed) }>
#mat_map = affine_map<(i, j) -> (i, j)>
#scalar_map = affine_map<(i, j) -> ()>

module {
  func.func @sum_nonzeros(%sparse: tensor<4x4xi32, #CSR>) -> tensor<i32> {
    %init = arith.constant dense<0> : tensor<i32>
    %total = linalg.generic {
        indexing_maps = [#mat_map, #scalar_map],
        iterator_types = ["reduction", "reduction"]}
      ins(%sparse : tensor<4x4xi32, #CSR>) outs(%init : tensor<i32>) {
      ^bb0(%val: i32, %acc: i32):
        %next = arith.addi %val, %acc : i32
        linalg.yield %next : i32
    } -> tensor<i32>
    return %total : tensor<i32>
  }
}
