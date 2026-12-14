sub isWeekdayCode(Int $code --> Bool) {
    so $code == (1 | 2 | 3 | 4 | 5)
}

say isWeekdayCode(3);
say isWeekdayCode(7);
