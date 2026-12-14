sub parallel-square(@xs) {
    @xs.hyper(batch => 2).map(* ** 2).Array
}

say parallel-square([1, 2, 3, 4, 5, 6]).raku;
say parallel-square([]).raku;
