// Ahead-of-time compile into a native Ark AOT image (.an) with zero JIT warmup:
// es2panda --extension=ets --output=hello.abc native-aot-image-compilation.ets
// ark_aot_compiler --aot-file=hello hello.abc
// ark --aot-file=hello --entry-point=native-aot-image-compilation.ETSGLOBAL::main hello.abc

export function greet(name: string): string {
  return `Hello, ${name}!`;
}

function main(): void {
  console.log(greet("Ada"));
}

main();
