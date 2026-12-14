let () = {
  let numbers = [1, 2, 3];
  let doubled = List.map(n => n * 2, numbers);
  let total = List.fold_left((sum, n) => sum + n, 0, doubled);
  assert(total == 12);
  Printf.printf("%d\n", total);
};
