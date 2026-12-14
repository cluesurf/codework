sub reformat(Str $date --> Str) {
    if $date ~~ m/^ (\d ** 4) '-' (\d ** 2) '-' (\d ** 2) $/ {
        return "$1/$2/$0";
    }
    $date
}

say reformat('2026-12-13');
say reformat('1999-01-05');
