let computeFactorial = target => {
  let rec factorial = n =>
    if (n <= 1) {
      1;
    } else {
      n * factorial(n - 1);
    };
  factorial(target);
};

let () = {
  assert(computeFactorial(5) == 120);
  assert(computeFactorial(0) == 1);
  Printf.printf("%d, %d\n", computeFactorial(5), computeFactorial(0));
};
