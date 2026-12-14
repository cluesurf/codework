param MAX_RETRIES = 3;

proc totalAttempts(extra: int): int {
  return MAX_RETRIES + extra;
}

assert(totalAttempts(2) == 5);
writeln(totalAttempts(2));
