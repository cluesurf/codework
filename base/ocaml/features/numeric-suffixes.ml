(* OCaml built-in literal suffixes fix integer widths: l (int32), L (int64), n (nativeint). *)
let medium = 255l
let wide = 1000L
let native_word = 42n

let () =
  let int32_bytes = 4 in
  let int64_bytes = 8 in
  let native_bytes = Sys.word_size / 8 in
  assert (Int32.to_int medium = 255);
  assert (Int64.to_int wide = 1000);
  assert (Nativeint.to_int native_word = 42);
  Printf.printf "%d, %d, %d\n" int32_bytes int64_bytes native_bytes
