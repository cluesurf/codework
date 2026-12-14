/**
 * Doubles an integer value.
 *
 * @param n the integer to double
 * @return twice [n]
 */
let double = n => n * 2;

let () = {
  let result = double(6);
  assert(result == 12);
  Printf.printf("%d\n", result);
};
