#include <iostream>

using f32x4 = float __attribute__((vector_size(16)));

int main() {
    f32x4 left{1.0f, 2.0f, 3.0f, 4.0f};
    f32x4 right{5.0f, 6.0f, 7.0f, 8.0f};
    f32x4 sum = left + right;
    std::cout << '[' << sum[0] << ", " << sum[1] << ", " << sum[2] << ", " << sum[3] << "]\n";
}
