class FIXED_WIDTH_DEMO
inherit
    PLATFORM
feature
    byte_sizes: TUPLE [s8, u16, s64: INTEGER]
        local
            small: INTEGER_8
            port: NATURAL_16
            counter: INTEGER_64
        do
            small := 127
            port := 65535
            counter := 1_000_000_000_000
            Result := [Integer_8_bytes, Natural_16_bytes, Integer_64_bytes]
        end
end
