type 'a box = { value : 'a }

let same_runtime_box () =
  let int_box : int box = { value = 1 } in
  let string_box : string box = { value = "a" } in
  let int_repr = Obj.repr int_box in
  let string_repr = Obj.repr string_box in
  Obj.tag int_repr = Obj.tag string_repr
  && Obj.size int_repr = Obj.size string_repr

let () =
  assert (same_runtime_box ());
  Printf.printf "%b\n" (same_runtime_box ())
