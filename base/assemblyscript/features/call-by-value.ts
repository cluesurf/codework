export function addTenLocally(amount: i32): i32 {
  amount = amount + 10;
  return amount;
}

let price: i32 = 50;
const updated: i32 = addTenLocally(price);
assert(updated == 60);
assert(price == 50);

let zeroPrice: i32 = 0;
assert(addTenLocally(zeroPrice) == 10 && zeroPrice == 0);
