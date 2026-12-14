type point = {
  x: int,
  y: int,
};

let manhattan = ({x, y}) => abs(x) + abs(y);

let () = {
  assert(manhattan({x: -3, y: 4}) == 7);
  assert(manhattan({x: 0, y: 5}) == 5);
  Printf.printf("%d, %d\n", manhattan({x: -3, y: 4}), manhattan({x: 0, y: 5}));
};
