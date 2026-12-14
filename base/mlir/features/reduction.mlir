// Reduce a 2x3 matrix along rows -> [6, 15] and across all elements -> 21
module {
  func.func @reduce_matrix(%mat: tensor<2x3xi32>) -> (tensor<2xi32>, tensor<i32>) {
    %init_rows = arith.constant dense<0> : tensor<2xi32>
    %row_sums = linalg.reduce ins(%mat : tensor<2x3xi32>)
        outs(%init_rows : tensor<2xi32>) dimensions = [1]
      (%in: i32, %acc: i32) {
        %s = arith.addi %in, %acc : i32
        linalg.yield %s : i32
      }
    %init_total = arith.constant dense<0> : tensor<i32>
    %total = linalg.reduce ins(%row_sums : tensor<2xi32>)
        outs(%init_total : tensor<i32>) dimensions = [0]
      (%in: i32, %acc: i32) {
        %s = arith.addi %in, %acc : i32
        linalg.yield %s : i32
      }
    return %row_sums, %total : tensor<2xi32>, tensor<i32>
  }
}
