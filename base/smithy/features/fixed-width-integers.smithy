$version: "2.0"

namespace example.numbers

structure FixedWidthMetrics {
    small: Byte = 127             // 1-byte signed integer
    port: Short = 32767           // 2-byte signed integer
    counter: Long = 1000000000000 // 8-byte signed integer
}
