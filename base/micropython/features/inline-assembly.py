# MicroPython ARM Thumb inline assembler compiles directly to machine instructions.
import micropython


@micropython.asm_thumb
def add_asm(r0, r1):
    add(r0, r0, r1)


if __name__ == "__main__":
    print(add_asm(19, 23))
