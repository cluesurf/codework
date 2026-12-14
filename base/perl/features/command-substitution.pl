use v5.40;

sub build_greeting() {
    my $word = `echo hello`;
    chomp $word;
    my $greeting = "$word world";
    return $greeting;
}

say build_greeting();
