let comparePair = (x, y) =>
  switch (x, y) {
  | (a, b) when a == b => "equal"
  | (a, b) when a > b => "greater"
  | _ => "less"
  };

let () = {
  assert(comparePair(3, 3) == "equal");
  assert(comparePair(5, 2) == "greater");
  assert(comparePair(1, 4) == "less");
  Printf.printf("%s, %s, %s\n", comparePair(3, 3), comparePair(5, 2), comparePair(1, 4));
};
