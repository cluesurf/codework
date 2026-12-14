#include <core.p4>

// Distinct nominal wrapper types (tenths of a degree)
type int<32> Celsius;
type int<32> Fahrenheit;

bool isBoiling(in Celsius temp) {
    return (int<32>)temp >= 32s1000; // 100.0 C
}

control DistinctWrappersDemo(out bool boiling) {
    apply {
        Celsius water = (Celsius)32s1000;
        // Raw int<32> or Fahrenheit cannot be passed to isBoiling
        boiling = isBoiling(water); // true
    }
}
