(
var small = Int8Array[127];
var port = Int16Array[65535.asInteger];
var counter = FloatArray[1000000000000.0];
// Fixed element widths: Int8Array = 1 byte, Int16Array = 2 bytes, 64-bit Float = 8 bytes.
[small[0], 1, 2, 8, counter[0]].postln;
)
