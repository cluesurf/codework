struct UserId(Int)

struct OrderId(Int)

fn fetch_order(order_id : OrderId) -> String {
  "order-\{order_id.0}"
}

fn main {
  let order = OrderId(7)
  let _user = UserId(7)
  // fetch_order(_user) // compile error: expected OrderId, found UserId
  println(fetch_order(order))
}
