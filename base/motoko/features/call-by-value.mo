func addTenLocally(amount : Int) : Int {
  var localAmount : Int = amount;
  localAmount := localAmount + 10;
  localAmount
};

var price : Int = 50;
let updated : Int = addTenLocally(price);

assert (updated == 60);
assert (price == 50);
assert (addTenLocally(0) == 10);
