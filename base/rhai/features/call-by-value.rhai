fn addTenLocally(amount) {
    amount = amount + 10;
    amount
}

let price = 50;
let returned = addTenLocally(price);

print(returned); // 60
print(price);    // 50
