func lineTotal(unitPrice : Int, quantity : Int) : Int {
  unitPrice * quantity
};

let total : Int = lineTotal(15, 3);
assert (total == 45);
// lineTotal(15, "3"); // compile error: Text is not compatible with Int
