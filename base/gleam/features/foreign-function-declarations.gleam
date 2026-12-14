// Gleam binds host Erlang (BEAM/NIF) and JavaScript functions with `@external`.
@external(erlang, "erlang", "abs")
@external(javascript, "./math_ffi.mjs", "abs")
pub fn foreign_abs(value: Int) -> Int

pub fn demo() -> #(Int, Int) {
  #(foreign_abs(-42), foreign_abs(17))
}
