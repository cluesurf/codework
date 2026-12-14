-- Quiet-NaN tag encoding for a 32-bit integer vs IEEE-754 double in one 64-bit word
local QNAN_INT_TAG = 0x7FF9000000000000
local TAG_MASK = 0xFFFF000000000000
local PAYLOAD_MASK = 0x00000000FFFFFFFF

local function encode_int(value)
  return QNAN_INT_TAG | (value & PAYLOAD_MASK)
end

local function encode_float(value)
  return (string.unpack("I8", string.pack("d", value)))
end

local function decode(word)
  if (word & TAG_MASK) == QNAN_INT_TAG then
    return "Int", (string.unpack("i4", string.pack("I4", word & PAYLOAD_MASK)))
  end
  return "Float", (string.unpack("d", string.pack("I8", word)))
end

local int_word = encode_int(42)
local float_word = encode_float(3.5)
print(decode(int_word))
print(decode(float_word))
