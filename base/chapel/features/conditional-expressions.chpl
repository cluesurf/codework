proc classify(temp: int): string {
  const tier = if temp >= 30 then "hot"
               else if temp >= 15 then "mild"
               else "cold";
  return tier;
}

assert(classify(32) == "hot");
assert(classify(20) == "mild");
assert(classify(5) == "cold");
writeln(classify(32), " ", classify(20), " ", classify(5));
