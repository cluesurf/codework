sub sumThree(Int $first, Int $second, Int $third --> Int) {
    $first + $second + $third
}

my @numbers = 4, 5, 6;
say sumThree(|@numbers);
say sumThree(|(10, -3, 2));
