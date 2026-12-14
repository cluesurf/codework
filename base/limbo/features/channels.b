sendValue(ch: chan of int) {
    ch <-= 21;
}

run(): int {
    ch := chan of int;
    spawn sendValue(ch);
    return (<-ch) * 2; # 42
}
