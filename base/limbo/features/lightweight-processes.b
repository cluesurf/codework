multiply(reply: chan of int, a, b: int) {
    reply <-= a * b;
}

run(): int {
    reply := chan of int;
    spawn multiply(reply, 6, 7);
    spawn multiply(reply, 3, 5);
    return (<-reply) + (<-reply); # 57
}
