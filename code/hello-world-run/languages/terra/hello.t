local C = terralib.includec("stdio.h")

terra main()
    C.printf("Hello, World!\n")
    return 0
end

main()
