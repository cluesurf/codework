proc total_chars(words: [] string): int {
  var total = 0;
  for word in words {
    total += word.size;
  }
  return total;
}

const words = ["ant", "bear", "cat"];
assert(total_chars(words) == 10);
writeln(total_chars(words));
