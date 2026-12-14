let allowed_roles = [ "admin"; "editor"; "viewer" ]

let is_allowed_role role = List.mem role allowed_roles

let () =
  assert (is_allowed_role "editor");
  assert (not (is_allowed_role "guest"));
  Printf.printf "%b, %b\n" (is_allowed_role "editor") (is_allowed_role "guest")
