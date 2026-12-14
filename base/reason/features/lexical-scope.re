let base = 10;

let addBase = x => x + base;

let callWithLocalShadow = () => {
  let base = 100;
  ignore(base);
  addBase(5);
};

let () = {
  let result = callWithLocalShadow();
  assert(result == 15);
  Printf.printf("%d\n", result);
};
