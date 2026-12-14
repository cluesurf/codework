// Single .mp source compiled to both LLVM native and wasm32 targets:
// magpie build --target native greet.mp && magpie build --target wasm32 greet.mp
module shared.greet
exports { @greet }
imports { }
digest "0000000000000000"

fn @greet(name: str) -> str {
bb0:
  %prefix: str = str.concat { lhs=const.str "Hello, ", rhs=%name }
  %out: str = str.concat { lhs=%prefix, rhs=const.str "!" }
  ret %out
}
