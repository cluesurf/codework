use v5.40;

sub evaluate_expression($source) {
    my $result = eval $source;
    die $@ if $@;
    return $result;
}

my $source = "6" . " * " . "7";
say evaluate_expression($source);
say evaluate_expression("10 + 5 * 2");
