const semverPattern: RegExp = /^\d+\.\d+\.\d+$/;

export function matches(version: string): boolean {
  return semverPattern.test(version);
}

console.log(matches("1.4.2"));
console.log(matches("v1.4"));
