bring math;

let halvings = (n: num): num => {
  let var current = n;
  let var steps = 0;
  while current > 1 {
    current = math.floor(current / 2);
    steps = steps + 1;
  }
  return steps;
};

assert(halvings(1) == 0);
assert(halvings(8) == 3);
