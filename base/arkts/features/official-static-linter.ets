// Run the official ArkTS static linter: codelinter check
// Writing `const temp: number = 5;` or `if (flag === true)` reports
// unused-variable and redundant-boolean-comparison diagnostics with exact spans.

export function isReady(flag: boolean): boolean {
  return flag;
}

console.log(isReady(true));
