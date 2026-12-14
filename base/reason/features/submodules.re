module Math = {
  let square = x => x * x;

  module Test = {
    let run = () => {
      assert(square(5) == 25);
      assert(square(-3) == 9);
    };
  };
};

let () = {
  assert(Math.square(5) == 25);
  Math.Test.run();
  Printf.printf("%d\n", Math.square(5));
};
