class LIBC_FFI_DEMO
feature
    c_abs (value: INTEGER_32): INTEGER_32
        external
            "C inline use <stdlib.h>"
        alias
            "return abs($value);"
        end

    check_abs: TUPLE [a, b: INTEGER_32]
        do
            Result := [c_abs (-42), c_abs (17)]
        end
end
