# Compile to portable CPython bytecode (.pyc): python3 -m py_compile hello.py
# Execute on the CPython bytecode VM: python3 __pycache__/hello.cpython-312.pyc
def hello() -> None:
    print("Hello, Ada!")


if __name__ == "__main__":
    hello()
