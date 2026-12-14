// asconfig.json declares the `greet-cli` build target directly for `asc`:
// {
//   "targets": {
//     "greet-cli": { "outFile": "build/greet-cli.wasm", "optimize": true }
//   }
// }
// Build with: asc assembly/greet-cli.ts --target greet-cli
export function greet(): string {
  return "Hello from greet-cli!";
}

assert(greet() == "Hello from greet-cli!");
