@0xa1c13347d63f5227;

# Cap'n Proto aligns structs to 64-bit words on the wire and uses annotations
# with explicit word padding to declare 64-byte cache-line alignment.
annotation alignBytes(struct) :UInt32;

struct CacheLineCounter $alignBytes(64) {
  count @0 :UInt64;
  pad1 @1 :UInt64;
  pad2 @2 :UInt64;
  pad3 @3 :UInt64;
  pad4 @4 :UInt64;
  pad5 @5 :UInt64;
  pad6 @6 :UInt64;
  pad7 @7 :UInt64;
}

const requiredAlignment :UInt32 = 64;
const initialCounter :CacheLineCounter = (count = 0);
