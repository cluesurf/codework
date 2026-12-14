#include <cstddef>
#include <cstdio>

template <typename T, std::size_t N>
struct FixedVec {
    T data[N];

    __host__ __device__ constexpr std::size_t length() const { return N; }
    __host__ __device__ constexpr T head() const requires (N > 0) { return data[0]; }
};

int main() {
    constexpr FixedVec<int, 3> vector{{1, 2, 3}};
    static_assert(vector.length() == 3 && vector.head() == 1);
    std::printf("len=%zu head=%d\n", vector.length(), vector.head());
}
