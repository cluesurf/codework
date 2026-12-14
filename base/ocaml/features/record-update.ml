type profile = { name : string; role : string; active : bool }

let () =
  let original = { name = "Ada"; role = "member"; active = true } in
  let promoted = { original with role = "admin" } in
  assert (promoted = { name = "Ada"; role = "admin"; active = true });
  assert (original.role = "member");
  Printf.printf "%s: %s -> %s\n" promoted.name original.role promoted.role
