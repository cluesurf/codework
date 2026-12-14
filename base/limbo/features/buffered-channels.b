bufferedDemo(): array of int {
    ch := chan[2] of int;
    ch <-= 10;
    ch <-= 20;
    first := <-ch;
    second := <-ch;
    return array[] of {first, second};
}
