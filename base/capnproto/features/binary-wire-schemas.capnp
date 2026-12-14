@0xdb1ec31127529c8e;

struct OrderEvent {
  orderId @0 :UInt64;
  sku @1 :Text;
  quantity @2 :UInt32;
}

interface OrderCodec {
  roundTrip @0 (event :OrderEvent) -> (decoded :OrderEvent);
}

const sampleOrder :OrderEvent = (
  orderId = 42,
  sku = "tea",
  quantity = 3
);
