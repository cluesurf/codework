let lineTotal = (unitPrice: num, quantity: num): num => {
  return unitPrice * quantity;
};

let total: num = lineTotal(15, 3);
assert(total == 45);
