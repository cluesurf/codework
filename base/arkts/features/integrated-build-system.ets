// build-profile.json5 declares the "greet-cli" module target for hvigor.
// Build directly with: hvigorw assembleHap --mode module -p target=greet-cli

export function greetCli(name: string): string {
  return `Hello from ${name}!`;
}

function main(): void {
  console.log(greetCli("greet-cli"));
}

main();
