let applyTwice = (operation, value) => operation(operation(value));

let () = {
  assert(applyTwice(x => x + 3, 4) == 10);
  assert(applyTwice(x => x * 2, 3) == 12);
  Printf.printf("%d, %d\n", applyTwice(x => x + 3, 4), applyTwice(x => x * 2, 3));
};
