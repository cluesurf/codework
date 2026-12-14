let pairIdentity = () => {
  let id = x => x;
  (id(42), id("ok"));
};

let () = {
  let (number, text) = pairIdentity();
  assert(number == 42 && text == "ok");
  Printf.printf("(%d, %s)\n", number, text);
};
