func factorial(n : Nat) : Nat {
  var acc : Nat = 1;
  var current : Nat = 2;
  while (current <= n) {
    acc *= current;
    current += 1;
  };
  acc
};

let powerOfTwo : Nat = 2 ** 100;
let fact30 : Nat = factorial(30);

assert (powerOfTwo == 1_267_650_600_228_229_401_496_703_205_376);
assert (fact30 == 265_252_859_812_191_058_636_308_480_000_000);
