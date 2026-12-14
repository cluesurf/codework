sub record-sign(Int $n, @log) {
    if $n > 0 {
        @log.push('pos');
    } elsif $n == 0 {
        @log.push('zero');
    } else {
        @log.push('neg');
    }
}

my @log;
record-sign(4, @log);
record-sign(0, @log);
record-sign(-9, @log);
say @log.join(', ');
