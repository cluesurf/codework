use v5.40;

sub display_name($nickname) {
    return defined($nickname) ? $nickname : "guest";
}

my $nickname = undef;
say display_name($nickname);
say display_name("Ada");
say display_name("") eq "" ? "empty" : "guest";
