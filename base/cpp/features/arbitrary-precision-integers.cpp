// Production code commonly uses boost::multiprecision::cpp_int or GMP mpz_class.
#include <cstdint>
#include <format>
#include <iostream>
#include <string>
#include <vector>

struct BigInt {
    static constexpr std::uint32_t BASE = 1'000'000'000u;
    std::vector<std::uint32_t> limbs{1};

    void multiplyBy(std::uint32_t factor) {
        std::uint64_t carry = 0;
        for (std::uint32_t& limb : limbs) {
            std::uint64_t product = static_cast<std::uint64_t>(limb) * factor + carry;
            limb = static_cast<std::uint32_t>(product % BASE);
            carry = product / BASE;
        }
        if (carry > 0) limbs.push_back(static_cast<std::uint32_t>(carry));
    }

    std::string toString() const {
        std::string text = std::to_string(limbs.back());
        for (auto it = limbs.rbegin() + 1; it != limbs.rend(); ++it) text += std::format("{:09}", *it);
        return text;
    }
};

int main() {
    BigInt power, factorial;
    for (int i = 0; i < 100; ++i) power.multiplyBy(2);
    for (std::uint32_t i = 2; i <= 30; ++i) factorial.multiplyBy(i);
    std::cout << power.toString() << '\n' << factorial.toString() << '\n';
}
