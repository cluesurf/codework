module type Showable = sig
  type t
  val show : t -> string
end

module IntShow = struct
  type t = int
  let show = string_of_int
end

module BoolShow = struct
  type t = bool
  let show = string_of_bool
end

let render_twice (type a) (module S : Showable with type t = a) (item : a) =
  S.show item ^ ", " ^ S.show item

let () =
  print_endline (render_twice (module IntShow) 7);
  print_endline (render_twice (module BoolShow) true)
