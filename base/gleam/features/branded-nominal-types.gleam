import gleam/int

pub type UserId {
  UserId(value: Int)
}

pub type OrderId {
  OrderId(value: Int)
}

pub fn fetch_order(order_id: OrderId) -> String {
  "order-" <> int.to_string(order_id.value)
}

pub fn demo() -> String {
  let _user = UserId(7)
  // Calling fetch_order(_user) is rejected at compile time.
  fetch_order(OrderId(7))
}
