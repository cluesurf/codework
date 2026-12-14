// Multiplies the input integer by two.
let doubleValue = n => {
  2 * n; // double the input
};

let () = {
  assert(doubleValue(6) == 12);
  assert(doubleValue(-3) == -6);
  Printf.printf("%d, %d\n", doubleValue(6), doubleValue(-3));
};
