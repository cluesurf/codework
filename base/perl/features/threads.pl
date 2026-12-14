use v5.40;
use threads;

sub partial_sum($values) {
    my $total = 0;
    $total += $_ for @$values;
    return $total;
}

sub threaded_sum($left, $right) {
    my $first_thread  = threads->create(\&partial_sum, $left);
    my $second_thread = threads->create(\&partial_sum, $right);
    return $first_thread->join() + $second_thread->join();
}

say threaded_sum([1, 2, 3], [4, 5, 6]);
