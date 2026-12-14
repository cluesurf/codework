let addTenLocally = (amount: num): num => {
  let var localAmount = amount;
  localAmount = localAmount + 10;
  return localAmount;
};

let var price = 50;
let updated = addTenLocally(price);

assert(updated == 60);
assert(price == 50);
