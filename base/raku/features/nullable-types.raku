sub findNick(Int:D $id --> Str) {
    $id == 1 ?? 'ada' !! Str
}

sub nickLength(Int:D $id --> Int:D) {
    with findNick($id) -> Str:D $nick {
        $nick.chars
    } else {
        0
    }
}

say nickLength(1);
say nickLength(9);
