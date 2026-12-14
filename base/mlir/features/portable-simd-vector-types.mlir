// Portable 4-lane f32 SIMD vector addition
module {
  func.func @simd_add() -> vector<4xf32> {
    %a = arith.constant dense<[1.0, 2.0, 3.0, 4.0]> : vector<4xf32>
    %b = arith.constant dense<[5.0, 6.0, 7.0, 8.0]> : vector<4xf32>
    %sum = arith.addf %a, %b : vector<4xf32>
    return %sum : vector<4xf32>
  }
}
