let total = 10;
let var innerTotal = 0;

{
  let total = 25;
  innerTotal = total;
}

let result = [innerTotal, total];
assert(result[0] == 25);
assert(result[1] == 10);
