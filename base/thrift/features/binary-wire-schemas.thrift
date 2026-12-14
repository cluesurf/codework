// Field-tagged binary wire schema for compact binary/compact protocols
namespace go orders

struct OrderEvent {
  1: required i64 order_id,
  2: required string sku,
  3: required i32 quantity,
}

service OrderBus {
  OrderEvent roundTrip(1: required OrderEvent event),
}
