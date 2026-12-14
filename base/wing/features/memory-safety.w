let sumImmutable = (values: Array<num>): num => {
  let var total = 0;
  for value in values {
    total = total + value;
  }
  return total;
};

let owned = MutArray<num>[10, 20, 30];
let total = sumImmutable(owned.copy());
owned.push(40);

assert(total == 60);
assert(owned.length == 4);
