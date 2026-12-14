let secondValue = ((_, second)) => second;

let () = {
  assert(secondValue((10, 42)) == 42);
  assert(secondValue(("skip", "keep")) == "keep");
  Printf.printf("%d, %s\n", secondValue((10, 42)), secondValue(("skip", "keep")));
};
