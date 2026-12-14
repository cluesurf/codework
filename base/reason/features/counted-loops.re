let sumSquares = (low, high) => {
  let total = ref(0);
  for (i in low to high) {
    total := total^ + i * i;
  };
  total^;
};

let () = {
  assert(sumSquares(1, 5) == 55);
  assert(sumSquares(1, 3) == 14);
  Printf.printf("%d, %d\n", sumSquares(1, 5), sumSquares(1, 3));
};
