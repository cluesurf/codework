@0xa14799eaf2f36114;

# Cap'n Proto encodes integers strictly as little-endian across all host CPUs;
# explicit big-endian network bytes are carried in Data octets.
annotation byteOrder(field) :Text;

struct NetworkHeader {
  port @0 :UInt16 = 0x1f90 $byteOrder("little-endian-wire");
  networkBytes @1 :Data = 0x"1f 90" $byteOrder("big-endian");
}

const httpAltHeader :NetworkHeader = (
  port = 8080,
  networkBytes = 0x"1f 90"
);
