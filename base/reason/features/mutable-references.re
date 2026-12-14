let addFive = cell => cell := cell^ + 5;

let () = {
  let total = ref(10);
  addFive(total);
  assert(total^ == 15);
  Printf.printf("%d\n", total^);
};
