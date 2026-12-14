const numbers = [0, 1, 2, 3, 4, 5, 6, 7];
const ref everySecond = numbers[1..<7 by 2];

assert(everySecond.size == 3);
assert(everySecond[1] == 1 && everySecond[3] == 3 && everySecond[5] == 5);
writeln(everySecond);
