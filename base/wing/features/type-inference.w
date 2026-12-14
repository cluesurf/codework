let numbers = [1, 2, 3];
let var sum = 0;

for item in numbers {
  let doubled = item * 2;
  sum = sum + doubled;
}

assert(sum == 12);
