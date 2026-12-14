@0xd6e69d18b195a0cf;

struct IntBox {
  value @0 :Int64;
}

struct BoolBox {
  value @0 :Bool;
}

interface Inspector {
  # AnyPointer is the universal pointer supertype in Cap'n Proto.
  describeAny @0 (value :AnyPointer) -> (tag :Text);
}

struct AnyCase {
  payload @0 :AnyPointer;
  expectedTag @1 :Text;
}

const intFortyTwo :IntBox = (value = 42);
const textOk :Text = "ok";
const boolTrue :BoolBox = (value = true);

const intCase :AnyCase = (payload = .intFortyTwo, expectedTag = "42");
const textCase :AnyCase = (payload = .textOk, expectedTag = "ok");
const boolCase :AnyCase = (payload = .boolTrue, expectedTag = "true");
