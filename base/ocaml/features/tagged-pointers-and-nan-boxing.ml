let qnan_int_tag = 0x7ff8_0001_0000_0000L
let payload_mask = 0x0000_0000_ffff_ffffL

let encode_int (n : int) : int64 =
  Int64.logor qnan_int_tag (Int64.logand (Int64.of_int n) payload_mask)

let encode_float (x : float) : int64 =
  Int64.bits_of_float x

let decode (word : int64) : string =
  if Int64.logand word 0xffff_ffff_0000_0000L = qnan_int_tag then
    Printf.sprintf "Int(%Ld)" (Int64.logand word payload_mask)
  else
    Printf.sprintf "Float(%.1f)" (Int64.float_of_bits word)

let () =
  print_endline (decode (encode_int 42));
  print_endline (decode (encode_float 3.5))
