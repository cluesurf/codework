use experimental :macros;

macro repeat-times($count, $action) {
    quasi {
        for ^({{{ $count }}}) {
            ({{{ $action }}})();
        }
    }
}

my Int $total = 0;
repeat-times(3, { $total += 1 });
say $total;

my Int $unchanged = 0;
repeat-times(0, { $unchanged += 1 });
say $unchanged;
