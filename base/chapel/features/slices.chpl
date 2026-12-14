const items = [10, 20, 30, 40, 50];
const ref middle = items[1..<4];
const total = + reduce middle;

assert(total == 90);
writeln(middle, " sum=", total);
