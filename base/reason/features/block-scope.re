let blockScopeDemo = () => {
  let total = 10;
  let innerTotal = {
    let total = 25;
    total;
  };
  (innerTotal, total);
};

let () = {
  let (inner, outer) = blockScopeDemo();
  assert(inner == 25 && outer == 10);
  Printf.printf("(%d, %d)\n", inner, outer);
};
