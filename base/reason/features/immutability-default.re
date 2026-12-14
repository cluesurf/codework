let () = {
  let base = 10;
  let next = base + 5;
  let count = ref(0);
  count := count^ + 1;
  count := count^ + 1;
  assert(base == 10);
  assert(next == 15);
  assert(count^ == 2);
  Printf.printf("base=%d next=%d count=%d\n", base, next, count^);
};
