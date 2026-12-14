// Compile directly to a standalone native binary:
//   ponyc -b hello
// Run:
//   ./hello
actor Main
  new create(env: Env) =>
    env.out.print("Hello, Ada!")
