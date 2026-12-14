let add = inflight (a: num, b: num): num => {
  return a + b;
};

test "add sums two integers" {
  assert(add(2, 3) == 5);
}
