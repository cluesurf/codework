package exponentiation_demo is
    -- VHDL requires explicit parentheses for chained exponentiation.
    constant right_grouped : integer := 2 ** (3 ** 2); -- 512
    constant three_to_four : integer := 3 ** 4;        -- 81
    -- Unary minus has lower precedence than **, so -2 ** 2 evaluates as -(2 ** 2).
    constant negated_power : integer := -2 ** 2;       -- -4
end package exponentiation_demo;
