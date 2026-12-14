use v5.40;

sub block_scope_demo() {
    my $total = 10;
    my $inner_total;
    {
        my $total = 25;
        $inner_total = $total;
    }
    return ($inner_total, $total);
}

say join(", ", block_scope_demo());
