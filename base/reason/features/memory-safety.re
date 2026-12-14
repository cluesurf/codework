/* Bounds-checked slice read before updating owned collection */
let sumSlice = (items: array(int)): int =>
  Array.fold_left((+), 0, items);

let () = {
  let items = ref([|2, 4, 6|]);
  let total = sumSlice(items^);
  items := Array.append(items^, [|8|]);
  Printf.printf("sum=%d len=%d\n", total, Array.length(items^));
};
