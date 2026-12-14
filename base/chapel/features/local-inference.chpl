proc summarize(): int {
  const count = 42;
  const scores = [1.5, 2.5];
  return count + scores.size;
}

assert(summarize() == 44);
writeln(summarize());
