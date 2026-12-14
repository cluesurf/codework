class RADIX_LITERAL_DEMO
feature
    all_forty_two: BOOLEAN
        local
            bin_val, oct_val, hex_val: INTEGER
        do
            bin_val := 0b101010
            oct_val := 0c52
            hex_val := 0x2A
            Result := (bin_val = 42) and (oct_val = 42) and (hex_val = 42)
        end
end
