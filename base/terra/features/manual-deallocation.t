local C = terralib.includec("stdlib.h")

terra sumHeapArray() : int
    var ptr = [&int](C.malloc(4 * sizeof(int)))
    ptr[0], ptr[1], ptr[2], ptr[3] = 5, 10, 15, 20
    var sum = 0
    for i = 0, 4 do
        sum = sum + ptr[i]
    end
    C.free(ptr)
    ptr = nil
    return sum
end

print(sumHeapArray())
