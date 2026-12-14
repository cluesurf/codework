let rec sumTo = (n, accumulator) =>
  if (n <= 0) {
    accumulator;
  } else {
    sumTo(n - 1, accumulator + n);
  };

let () = {
  let total = sumTo(100_000, 0);
  assert(total == 5_000_050_000);
  Printf.printf("%d\n", total);
};
