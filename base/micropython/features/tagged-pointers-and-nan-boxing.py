# MicroPython tags mp_obj_t words (and supports 64-bit NaN-boxing via OBJ_REPR_D).
import struct

INT_TAG = 0x7FF9_0000_0000_0000
TAG_MASK = 0xFFFF_0000_0000_0000


def encode_int(value):
    return INT_TAG | (value & 0xFFFF_FFFF)


def encode_float(value):
    return struct.unpack("<Q", struct.pack("<d", value))[0]


def decode(word):
    if (word & TAG_MASK) == INT_TAG:
        raw = word & 0xFFFF_FFFF
        signed = raw - 0x1_0000_0000 if raw & 0x8000_0000 else raw
        return ("Int", signed)
    return ("Float", struct.unpack("<d", struct.pack("<Q", word))[0])


print(struct.calcsize("<Q"), decode(encode_int(42)), decode(encode_float(3.5)))
