let applyTwice = (fn: (num): num, value: num): num => {
  return fn(fn(value));
};

let result = applyTwice((x: num): num => { return x + 3; }, 4);
assert(result == 10);
