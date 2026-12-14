// Native ReScript build manifest in `rescript.json`:
//   {
//     "name": "greet-cli",
//     "sources": [{"dir": "src"}],
//     "package-specs": [{"module": "esmodule", "in-source": true}],
//     "suffix": ".res.mjs"
//   }
// Build with `rescript build` and run `node src/GreetCli.res.mjs Ada`.
@val @scope("process") external argv: array<string> = "argv"

let name = argv->Array.get(2)->Option.getOr("Ada")
Console.log(`Hello, ${name}!`)
