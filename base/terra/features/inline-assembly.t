terra addAsm(a : uint64, b : uint64) : uint64
    return terralib.asm(uint64, "addq $1, $0", "=r,r,0", a, b)
end

print(addAsm(19, 23))
