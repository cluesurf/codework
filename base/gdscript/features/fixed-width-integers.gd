extends RefCounted

static func run() -> Dictionary:
	var buffer := PackedByteArray()
	buffer.resize(11)
	buffer.encode_s8(0, 127)
	buffer.encode_u16(1, 65535)
	buffer.encode_s64(3, 1_000_000_000_000)
	return {
		"int8": [1, buffer.decode_s8(0)],
		"uint16": [2, buffer.decode_u16(1)],
		"int64": [8, buffer.decode_s64(3)],
	}
