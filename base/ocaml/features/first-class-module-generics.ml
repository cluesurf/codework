module type Monoid = sig
  type t
  val empty : t
  val combine : t -> t -> t
end

module IntSumMonoid = struct
  type t = int
  let empty = 0
  let combine = ( + )
end

module StringConcatMonoid = struct
  type t = string
  let empty = ""
  let combine = ( ^ )
end

let fold_all (type a) (module M : Monoid with type t = a) items =
  List.fold_left M.combine M.empty items

let () =
  Printf.printf "%d\n" (fold_all (module IntSumMonoid) [2; 3; 5]);
  print_endline (fold_all (module StringConcatMonoid) ["a"; "b"; "c"])
