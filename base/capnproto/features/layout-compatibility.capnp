@0xfc98af69e32dce31;

# Fields pack at fixed offsets in the data section matching C-ABI layout:
# tag at offset 0, flags at offset 1, length at offset 2 (4 payload bytes).
annotation abiLayout(struct) :Text;

struct PacketHeader $abiLayout("c-compatible-offsets") {
  tag @0 :UInt8;
  flags @1 :UInt8;
  length @2 :UInt16;
}

struct LayoutOffsets {
  payloadBytes @0 :UInt8 = 4;
  tagOffset @1 :UInt8 = 0;
  flagsOffset @2 :UInt8 = 1;
  lengthOffset @3 :UInt8 = 2;
}

const sampleHeader :PacketHeader = (tag = 1, flags = 0, length = 64);
const expectedOffsets :LayoutOffsets = ();
