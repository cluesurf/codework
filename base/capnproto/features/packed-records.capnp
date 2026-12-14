@0xa7f8b470ee068974;

# Standard structs occupy 64-bit aligned words (8 bytes for tag + id);
# packed wire encoding strips zero-padding bytes down to compact framing.
annotation packedWire(struct) :Void;

struct Header {
  tag @0 :UInt8;
  id @1 :UInt32;
}

struct PackedHeader $packedWire {
  tag @0 :UInt8;
  id @1 :UInt32;
}

const standardWordBytes :UInt8 = 8;
const packedPayloadBytes :UInt8 = 5;
const sampleHeader :Header = (tag = 1, id = 42);
const samplePackedHeader :PackedHeader = (tag = 1, id = 42);
