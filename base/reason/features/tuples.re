let () = {
  let record = ("Ada", 1843);
  let (name, year) = record;
  assert(name == "Ada" && year == 1843);
  Printf.printf("%s, %d\n", name, year);
};
