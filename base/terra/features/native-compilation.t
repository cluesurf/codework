local C = terralib.includec("stdio.h")

terra main() : int
    C.printf("Hello, Ada!\n")
    return 0
end

terralib.saveobj("hello", { main = main })
