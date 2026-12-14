// corral.json:
// {
//   "info": { "name": "hello-demo", "version": "0.1.0" },
//   "packages": ["."],
//   "deps": []
// }
//
// Build with Corral: corral run -- ponyc -b hello-demo
actor Main
  new create(env: Env) =>
    env.out.print("hello-demo")
