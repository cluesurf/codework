let () =
  let is_ready = true in
  let has_error = false in
  assert (is_ready && not has_error);
  assert (not (not is_ready || has_error));
  assert (not (false || 3 > 5));
  (* Writing [if 1 then ...] is a compile-time type error: OCaml requires [bool]. *)
  Printf.printf "%b\n" (is_ready && not has_error)
