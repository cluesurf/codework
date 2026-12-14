export function addTenLocally(amount: number): number {
  amount = amount + 10;
  return amount;
}

const price: number = 50;
const increased: number = addTenLocally(price);

console.log(increased, price);
console.log(addTenLocally(0));
