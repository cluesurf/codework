let codeFor = color =>
  switch (color) {
  | `Red => 1
  | `Blue => 2
  };

let wideHandler = color =>
  switch (color) {
  | `Red => "warm"
  | `Blue
  | `Green => "cool"
  };

let () = {
  let color: [`Red | `Blue] = `Blue;
  let mood = wideHandler((color :> [`Red | `Blue | `Green]));
  assert(codeFor(`Red) == 1);
  assert(mood == "cool");
  Printf.printf("%d, %s\n", codeFor(`Red), mood);
};
