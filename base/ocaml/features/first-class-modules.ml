module type Codec = sig
  val encode : int -> string
end

module DecCodec = struct
  let encode = string_of_int
end

module HexCodec = struct
  let encode n = Printf.sprintf "%x" n
end

let run_codec use_hex value =
  let (module C : Codec) =
    if use_hex then (module HexCodec) else (module DecCodec)
  in
  C.encode value

let () =
  print_endline (run_codec false 255);
  print_endline (run_codec true 255)
