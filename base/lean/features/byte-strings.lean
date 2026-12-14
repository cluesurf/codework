def magic : ByteArray :=
  ByteArray.mk #[80, 78, 71, 0x0A]

def byteCount : Nat := magic.size
def octets : Array Nat := magic.data.map UInt8.toNat

#guard byteCount == 4
#guard octets == #[80, 78, 71, 10]
