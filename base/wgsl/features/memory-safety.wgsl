fn sumSlice(values: ptr<function, array<i32, 3>>) -> i32 {
    return (*values)[0] + (*values)[1] + (*values)[2];
}

fn borrowThenMutate() -> i32 {
    var owned = array<i32, 3>(10, 20, 30);
    let initialSum = sumSlice(&owned);
    owned[0] = owned[0] + initialSum;
    return owned[0];
}
