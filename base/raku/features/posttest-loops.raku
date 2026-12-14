sub count-digits(Int $value is copy --> Int) {
    my Int $digits = 0;
    repeat {
        $value div= 10;
        $digits += 1;
    } while $value > 0;
    $digits
}

say count-digits(0);
say count-digits(4096);
