@0xe45bf1fc660af6ee;

struct LineItem {
  unitPrice @0 :UInt64;
  quantity @1 :UInt32;
}

interface PricingService {
  lineTotal @0 (unitPrice :UInt64, quantity :UInt32) -> (total :UInt64);
}

const sampleItem :LineItem = (unitPrice = 15, quantity = 3);
const sampleTotal :UInt64 = 45;
