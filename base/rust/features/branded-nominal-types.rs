#[repr(transparent)]
struct UserId(u64);

#[repr(transparent)]
struct OrderId(u64);

fn fetch_order(order_id: OrderId) -> String {
    format!("order-{}", order_id.0)
}

fn main() {
    let _user = UserId(7);
    let order = OrderId(7);
    // fetch_order(_user) is rejected at compile time.
    println!("{}", fetch_order(order));
}
