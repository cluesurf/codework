module type DISTANCE = {
  type t;
  let of_int: int => t;
  let add: (t, t) => t;
  let to_int: t => int;
};

module Meters: DISTANCE = {
  type t = int;
  let of_int = n => n;
  let add = (a, b) => a + b;
  let to_int = meters => meters;
};

/* `Meters.of_int(3) + 4` fails to compile because `Meters.t` is opaque. */
let () = {
  let total = Meters.to_int(Meters.add(Meters.of_int(3), Meters.of_int(4)));
  assert(total == 7);
  Printf.printf("%d\n", total);
};
