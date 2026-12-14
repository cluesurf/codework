let addOne = (x: num): num => { return x + 1; };
let square = (x: num): num => { return x * x; };

let ops: Array<(num): num> = [addOne, square];
let var value = 3;
for op in ops {
  value = op(value);
}

assert(value == 16);
