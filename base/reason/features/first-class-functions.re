let addOne = x => x + 1;
let square = x => x * x;

let applyAll = (operations, initial) =>
  List.fold_left((current, operation) => operation(current), initial, operations);

let () = {
  let result = applyAll([addOne, square], 3);
  assert(result == 16);
  Printf.printf("%d\n", result);
};
