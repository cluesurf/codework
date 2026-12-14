# Compile to native machine code in MicroPython:
#   mpy-cross -X emit=native hello.py -o hello.mpy
# Or freeze into a standalone firmware binary via manifest.py: freeze("hello.py")
import micropython


@micropython.native
def hello():
    print("Hello, Ada!")


if __name__ == "__main__":
    hello()
