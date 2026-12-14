// Linted with ESLint (`typescript-eslint`) or Biome (`biome check`):
// - Flags unused local `temp` (`@typescript-eslint/no-unused-vars`).
// - Flags `flag == true` (`eqeqeq` and `@typescript-eslint/no-unnecessary-boolean-literal-compare`).
export function checkFlag(flag: boolean): boolean {
  const temp = 5;
  return flag == true;
}

export function cleanCheckFlag(flag: boolean): boolean {
  return flag;
}

console.log(checkFlag(true), cleanCheckFlag(true));
