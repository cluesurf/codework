export function requireUpper(text: string | null): string {
  return text!.toUpperCase();
}

assert(requireUpper("ada") == "ADA");
// requireUpper(null) traps at runtime when dereferencing the null assertion.
