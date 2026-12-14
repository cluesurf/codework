const nums = [1, 2, 3];
const doubled = [x in nums] x * 2;
var total = 0;

for value in doubled {
  total += value;
}

assert(total == 12);
writeln(total);
