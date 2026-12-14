function Integer factorial(Integer n);
    return (n <= 1) ? 1 : n * factorial(n - 1);
endfunction

// Elaborated at compile time into the constant 720 with zero runtime loop work
UInt#(16) fact6 = fromInteger(factorial(6));
