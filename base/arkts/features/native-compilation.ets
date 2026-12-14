// Compile ArkTS to bytecode and native machine code via ArkCompiler:
// es2panda --extension=ets --output=hello.abc native-compilation.ets
// ark_aot_compiler --aot-file=hello native-compilation.abc

export function greet(name: string): string {
  return `Hello, ${name}!`;
}

function main(): void {
  console.log(greet("Ada"));
}

main();
