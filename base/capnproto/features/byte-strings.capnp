@0x817ec2b07f646b7a;

# Cap'n Proto represents raw byte strings as Data using 0x hex literals.
const magic :Data = 0x"50 4e 47 0a";
const magicOctets :List(UInt8) = [80, 78, 71, 10];
const magicLength :UInt32 = 4;

struct PngSignature {
  magic @0 :Data = 0x"50 4e 47 0a";
  byteCount @1 :UInt32 = 4;
}

const defaultSignature :PngSignature = ();
