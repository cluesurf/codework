#include <cstdint>
#include <iostream>

struct UartControl {
    volatile std::uint32_t raw;

    void configure(std::uint32_t enable, std::uint32_t baudDivider) {
        raw = ((baudDivider & 0x7Fu) << 1) | (enable & 0x1u);
    }
};

inline UartControl* uartHardwareRegister() {
    return reinterpret_cast<UartControl*>(static_cast<std::uintptr_t>(0x40001000u));
}

int main() {
    UartControl simulatedRegister{0};
    simulatedRegister.configure(1, 12);
    std::cout << "0x" << std::hex << simulatedRegister.raw << '\n';
}
