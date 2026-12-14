// Build a statically linked executable (Linux musl toolchain):
//   ponyc --static -b hello
// Inspect shared library dependencies:
//   ldd ./hello
actor Main
  new create(env: Env) =>
    env.out.print("Hello, Ada!")
