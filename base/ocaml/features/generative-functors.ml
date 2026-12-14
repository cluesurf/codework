module NewId () : sig
  type t
  val make : int -> t
  val show : t -> string
end = struct
  type t = int
  let make n = n
  let show = string_of_int
end

module UserId = NewId ()
module OrderId = NewId ()

let () =
  print_endline (UserId.show (UserId.make 1))
  (* Compile-time type mismatch: OrderId.show (UserId.make 1) *)
