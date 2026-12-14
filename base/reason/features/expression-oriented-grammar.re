let parity = n => {
  let label =
    if (n mod 2 == 0) {
      "even";
    } else {
      "odd";
    };
  label;
};

let () = {
  assert(parity(4) == "even");
  assert(parity(7) == "odd");
  Printf.printf("%s, %s\n", parity(4), parity(7));
};
