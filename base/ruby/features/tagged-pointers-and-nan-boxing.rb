QUIET_NAN_TAG = 0x7FF8_0001_0000_0000
TAG_MASK = 0xFFFF_FFFF_0000_0000
PAYLOAD_MASK = 0x0000_0000_FFFF_FFFF

def encode_int(value)
  QUIET_NAN_TAG | (value & PAYLOAD_MASK)
end

def encode_float(value)
  [value].pack("G").unpack1("Q>")
end

def decode(word)
  if (word & TAG_MASK) == QUIET_NAN_TAG
    raw = word & PAYLOAD_MASK
    signed = raw >= 0x8000_0000 ? raw - 0x1_0000_0000 : raw
    [:int, signed]
  else
    [:float, [word].pack("Q>").unpack1("G")]
  end
end

p decode(encode_int(42))
p decode(encode_float(3.5))
