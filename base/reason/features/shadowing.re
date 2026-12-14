let () = {
  let value = "42";
  let value = int_of_string(value);
  let value = value * 2;
  assert(value == 84);
  Printf.printf("%d\n", value);
};
