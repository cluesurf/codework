package string_literals_demo is
    -- Doubled quotes embed a literal quote; LF is the standard line feed character.
    constant greeting        : string  := "Hello, ""world""" & LF;
    constant greeting_length : natural := greeting'length;
    constant ends_with_lf    : boolean := (greeting(greeting'right) = LF);
end package string_literals_demo;
