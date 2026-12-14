// Single shared MLIR module lowered to LLVM native (--convert-func-to-llvm)
// or readable C++ (--convert-func-to-emitc | mlir-translate --mlir-to-cpp)
module {
  func.func @greet_len(%name_len: index) -> index {
    %prefix = arith.constant 8 : index
    %total = arith.addi %prefix, %name_len : index
    return %total : index
  }
}
