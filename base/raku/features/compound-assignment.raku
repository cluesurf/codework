sub bumpSlot(@counts, &get-index) {
    @counts[get-index()] += 5;
}

my @counts = 10, 20;
my Int $call-counter = 0;
my &get-index = sub {
    $call-counter += 1;
    1
};

bumpSlot(@counts, &get-index);
say @counts.join(', ');
say $call-counter;
