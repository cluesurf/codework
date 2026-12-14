# Bare-metal MicroPython (ports/bare-arm, ports/minimal) runs with zero OS or libc.
# @micropython.viper emits direct 32-bit machine instructions without heap allocation.
import micropython


@micropython.viper
def add_mmio(a: int, b: int) -> int:
    return a + b


if __name__ == "__main__":
    print(add_mmio(19, 23))
