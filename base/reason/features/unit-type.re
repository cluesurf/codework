let recordPing = (): unit => ();

let verifyUnit = () => {
  let completed: unit = recordPing();
  completed == ();
};

let () = {
  assert(verifyUnit());
  Printf.printf("%b\n", verifyUnit());
};
