my $value = '42';
my $final = do {
    my $value = OUTER::<$value>.Int;
    do {
        my $value = OUTER::<$value> * 2;
        $value
    }
};

say $final;
