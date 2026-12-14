OPENQASM 3.0;

// Raw 4-byte sequence: ASCII 'P', 'N', 'G', followed by 0x0A
array[uint[8], 4] magic = {0x50, 0x4E, 0x47, 0x0A};

uint[32] byteCount = sizeof(magic);
uint[8] firstByte = magic[0];
uint[8] lastByte = magic[3];
