let lineTotal = (unitPrice: int, quantity: int): int => unitPrice * quantity;

let () = {
  let total: int = lineTotal(15, 3);
  assert(total == 45);
  Printf.printf("%d\n", total);
};
