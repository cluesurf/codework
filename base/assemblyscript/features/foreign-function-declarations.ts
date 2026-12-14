// Binds to host-supplied WebAssembly import `env.abs` (such as a C libc shim).
@external("env", "abs")
declare function cAbs(value: i32): i32;

export function runExternalAbs(): Array<i32> {
  return [cAbs(-42), cAbs(17)];
}
