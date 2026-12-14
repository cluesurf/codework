let inspect = pair =>
  switch (pair) {
  | (x, y) as whole => (x + y, whole)
  };

let () = {
  assert(inspect((3, 7)) == (10, (3, 7)));
  assert(inspect((0, 5)) == (5, (0, 5)));
  let (sum, (first, second)) = inspect((3, 7));
  Printf.printf("(%d, (%d, %d))\n", sum, first, second);
};
