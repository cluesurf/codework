# cython: language_level=3
# Compile directly into a standalone native executable:
#   cython -3 --embed hello.pyx -o hello.c
#   cc -O2 hello.c -o hello $(python3-config --includes --ldflags --embed)
#   ./hello

def main():
    print("Hello, Ada!")


if __name__ == "__main__":
    main()
