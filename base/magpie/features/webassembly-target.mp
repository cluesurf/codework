// Compile to WebAssembly: magpie build --target wasm32 --entry add.mp
module wasm.math
exports { @add }
imports { }
digest "0000000000000000"

fn @add(a: i32, b: i32) -> i32 {
bb0:
  %sum: i32 = i.add { lhs=%a, rhs=%b }
  ret %sum
}
