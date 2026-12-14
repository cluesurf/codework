// 3-element moving-window sum over [1, 2, 3, 4, 5] with zero-padded edges
module {
  func.func @stencil_sum(%input: tensor<5xi32>) -> tensor<5xi32> {
    %c0 = arith.constant 0 : i32
    %padded = tensor.pad %input low[1] high[1] {
      ^bb0(%i: index):
        tensor.yield %c0 : i32
    } : tensor<5xi32> to tensor<7xi32>
    %kernel = arith.constant dense<[1, 1, 1]> : tensor<3xi32>
    %init = arith.constant dense<0> : tensor<5xi32>
    %out = linalg.conv_1d ins(%padded, %kernel : tensor<7xi32>, tensor<3xi32>)
      outs(%init : tensor<5xi32>) -> tensor<5xi32>
    return %out : tensor<5xi32>
  }
}
