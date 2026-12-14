type profile = {
  name: string,
  role: string,
  active: bool,
};

let () = {
  let original = {name: "Ada", role: "member", active: true};
  let promoted = {...original, role: "admin"};
  assert(promoted.name == "Ada" && promoted.role == "admin" && promoted.active);
  assert(original.role == "member");
  Printf.printf("%s: %s -> %s\n", promoted.name, original.role, promoted.role);
};
