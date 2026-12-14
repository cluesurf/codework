sub fibonacci {
    gather {
        my ($previous, $current) = 0, 1;
        loop {
            take $previous;
            ($previous, $current) = $current, $previous + $current;
        }
    }
}

my @first-six = fibonacci()[^6];
say @first-six.raku;
