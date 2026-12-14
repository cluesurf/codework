use v5.40;

sub dynamic_sequence() {
    my $slot = 10;
    my $added = $slot + 5;

    $slot = "ten";
    my $text_length = length($slot);

    return ($added, $text_length);
}

say join(", ", dynamic_sequence());
