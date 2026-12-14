module type Ord = sig
  type t
  val compare : t -> t -> int
end

module MakeSet (O : Ord) : sig
  type t
  val singleton : O.t -> t
  val mem : O.t -> t -> bool
end = struct
  type t = O.t list
  let singleton x = [x]
  let mem x xs = List.exists (fun y -> O.compare x y = 0) xs
end

module S1 = MakeSet (Int)
module S2 = MakeSet (Int)

let () = Printf.printf "%b\n" (S2.mem 3 (S1.singleton 3))
