// FAUST `int` signals are fixed 32-bit signed integers (`int32_t`, 4 bytes) everywhere.
// Narrower fixed-width bounds are represented with explicit masks on `int`.
int8Value = int(127) & 255;       // 1-byte signed max: 127
uint16Value = int(65535) & 65535; // 2-byte unsigned max: 65535
int32Value = int(2147483647);     // 4-byte native FAUST int max

// Corresponding byte widths for 8-bit, 16-bit, and native 32-bit integer values
widths = 1, 2, 4;

process = int8Value, uint16Value, int32Value, widths;
