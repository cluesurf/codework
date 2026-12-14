// Distinct axis encodings prevent accidentally adding swapped tensor layouts
#feature_batch = #sparse_tensor.encoding<{ map = (feature, batch) -> (feature : dense, batch : dense) }>
#batch_feature = #sparse_tensor.encoding<{ map = (batch, feature) -> (batch : dense, feature : dense) }>

module {
  func.func @transpose_before_add(
      %weights: tensor<4x8xf32, #feature_batch>,
      %other: tensor<8x4xf32, #batch_feature>,
      %init: tensor<4x8xf32, #feature_batch>) -> tensor<4x8xf32, #feature_batch> {
    %aligned = linalg.transpose ins(%other : tensor<8x4xf32, #batch_feature>)
      outs(%init : tensor<4x8xf32, #feature_batch>) permutation = [1, 0]
    %out = arith.addf %weights, %aligned : tensor<4x8xf32, #feature_batch>
    return %out : tensor<4x8xf32, #feature_batch>
  }
}
