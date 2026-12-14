# Compile to a standalone native binary via Nuitka:
#   nuitka --onefile hello.py -o hello
#   ./hello
def main() -> None:
    print("Hello, Ada!")


if __name__ == "__main__":
    main()
