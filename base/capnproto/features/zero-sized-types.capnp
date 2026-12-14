@0xee3e6918d6bbbe4f;

# Void fields occupy 0 bytes in a struct data section, and an empty struct
# carries static nominal identity with a 0-byte body.
struct Verified {}

struct Token {
  id @0 :UInt64;
  verified @1 :Void = void;
  proof @2 :Verified;
}

interface TokenVerifier {
  verifyToken @0 (token :Token) -> (id :UInt64);
}

const verifiedSizeBytes :UInt8 = 0;
const sampleToken :Token = (id = 7, verified = void, proof = ());
