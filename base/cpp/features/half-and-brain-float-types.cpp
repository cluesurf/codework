#include <iostream>

int main() {
    using float16 = _Float16;
    static_assert(sizeof(float16) == 2);

    float16 first = static_cast<float16>(1.5f);
    float16 second = static_cast<float16>(2.25f);
    float16 sum = first + second;
    float16 quantized = static_cast<float16>(1000.5f);

    std::cout << "bytes=" << sizeof(float16)
              << " sum=" << static_cast<float>(sum)
              << " quantized=" << static_cast<float>(quantized) << '\n';
}
