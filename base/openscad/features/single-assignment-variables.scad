// Single-assignment semantics with runtime consistency check
answer = 42;

module verify_answer(candidate) {
  assert(candidate == answer, str("conflicting value: ", candidate));
  echo("matched", answer);
}

verify_answer(42);
// verify_answer(99); // triggers assertion failure
