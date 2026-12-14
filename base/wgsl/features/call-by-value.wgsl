fn addTenLocally(amount: i32) -> i32 {
    var localAmount = amount;
    localAmount = localAmount + 10;
    return localAmount;
}

fn inspectCall() -> vec2<i32> {
    let price: i32 = 50;
    let updated: i32 = addTenLocally(price);
    return vec2<i32>(updated, price);
}
