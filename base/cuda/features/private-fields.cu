#include <cstdio>

class SecretCounter {
public:
    __host__ __device__ int next() {
        ++count_;
        return count_;
    }

private:
    int count_ = 0;
};

int main() {
    SecretCounter counter{};
    // counter.count_ fails compilation because count_ is private.
    std::printf("%d %d\n", counter.next(), counter.next());
}
