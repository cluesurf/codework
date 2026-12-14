let halvings = start => {
  let current = ref(start);
  let steps = ref(0);
  while (current^ > 1) {
    current := current^ / 2;
    steps := steps^ + 1;
  };
  steps^;
};

let () = {
  assert(halvings(16) == 4);
  assert(halvings(1) == 0);
  Printf.printf("%d, %d\n", halvings(16), halvings(1));
};
