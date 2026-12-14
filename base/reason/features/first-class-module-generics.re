module type Monoid = {
  type t;
  let empty: t;
  let combine: (t, t) => t;
};

module IntSumMonoid = {
  type t = int;
  let empty = 0;
  let combine = (a, b) => a + b;
};

module StringConcatMonoid = {
  type t = string;
  let empty = "";
  let combine = (a, b) => a ++ b;
};

let foldAll = (type a, (module M: Monoid with type t = a), items: list(a)): a =>
  List.fold_left(M.combine, M.empty, items);

let () = {
  let sum = foldAll((module IntSumMonoid), [2, 3, 5]);
  let joined = foldAll((module StringConcatMonoid), ["a", "b", "c"]);
  assert(sum == 10);
  assert(joined == "abc");
  Printf.printf("%d, %s\n", sum, joined);
};
