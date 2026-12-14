// Compile into portable Ark bytecode (.abc) and run on the managed Ark VM:
// es2panda --extension=ets --output=hello.abc bytecode-virtual-machine.ets
// ark --entry-point=bytecode-virtual-machine.ETSGLOBAL::main hello.abc

export function greet(name: string): string {
  return `Hello, ${name}!`;
}

function main(): void {
  console.log(greet("Ada"));
}

main();
