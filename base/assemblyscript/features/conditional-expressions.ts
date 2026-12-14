export function classify(temperature: i32): string {
  const tier: string =
    temperature >= 30 ? "hot" : temperature >= 15 ? "mild" : "cold";
  return tier;
}

assert(classify(32) == "hot");
assert(classify(20) == "mild");
assert(classify(5) == "cold");
