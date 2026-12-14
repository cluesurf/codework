data _null_;
    bin_val = input('101010', binary6.);
    oct_val = input('52', octal2.);
    hex_val = 02Ax;
    all_equal = (bin_val = oct_val and oct_val = hex_val and hex_val = 42);
    put bin_val= oct_val= hex_val= all_equal=;
run;
