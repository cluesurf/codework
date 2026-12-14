let multiply = (a, b) => a * b;

let () = {
  let double = multiply(2);
  assert(double(9) == 18);
  assert(multiply(2)(9) == 18);
  Printf.printf("%d\n", double(9));
};
