package radix_literals_demo is
    constant binary_val : integer := 2#101010#;
    constant octal_val  : integer := 8#52#;
    constant hex_val    : integer := 16#2A#;
    constant all_equal  : boolean :=
        (binary_val = 42) and (octal_val = binary_val) and (hex_val = binary_val);
end package radix_literals_demo;
