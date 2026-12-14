// Project manifests managed with npm/pnpm and `rescript build`:
//   package.json:  {"name": "hello-demo", "scripts": {"build": "rescript build"}}
//   rescript.json: {"name": "hello-demo", "sources": ["src"]}
// Install and compile with: `npm install && npm run build`
let packageName = "hello-demo"
let status = `${packageName} built cleanly`

assert(status == "hello-demo built cleanly")
Console.log(status)
