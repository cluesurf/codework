# Build a single statically linked binary with zero shared-library dependencies:
# qs build --static hello.qs -o hello
# file hello && ldd hello

func hello() {
    print("Hello, Ada!")
}

hello()
