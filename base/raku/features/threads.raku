sub threadedSum(@left, @right --> Int) {
    my @slots = 0, 0;
    my $first  = Thread.start(name => 'left',  sub { @slots[0] = @left.sum });
    my $second = Thread.start(name => 'right', sub { @slots[1] = @right.sum });
    $first.finish;
    $second.finish;
    @slots[0] + @slots[1]
}

say threadedSum([1, 2, 3], [4, 5, 6]);
