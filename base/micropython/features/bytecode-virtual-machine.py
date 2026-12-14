# Compile to portable MicroPython bytecode (.mpy):
#   mpy-cross hello.py -o hello.mpy
# Execute on the MicroPython bytecode VM:
#   micropython -m hello
def hello():
    print("Hello, Ada!")


if __name__ == "__main__":
    hello()
