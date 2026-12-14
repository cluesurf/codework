use v5.40;

sub record_sign($n, $log) {
    if ($n > 0) {
        push @$log, "pos";
    }
    elsif ($n == 0) {
        push @$log, "zero";
    }
    else {
        push @$log, "neg";
    }
}

my @log;
record_sign(4, \@log);
record_sign(0, \@log);
record_sign(-9, \@log);
say join(", ", @log);
