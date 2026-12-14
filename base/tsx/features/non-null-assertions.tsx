export function requireUpper(text: string | null): string {
  return text!.toUpperCase();
}

console.log(requireUpper("ada"));
try {
  requireUpper(null);
} catch (error) {
  console.log((error as Error).name);
}
