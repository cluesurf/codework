let makeAdder = step => value => value + step;

let () = {
  let addFive = makeAdder(5);
  assert(addFive(7) == 12);
  assert(makeAdder(10)(3) == 13);
  Printf.printf("%d, %d\n", addFive(7), makeAdder(10)(3));
};
