Value: adt {
    pick {
    Num => n: int;
    Err => code: string;
    }
};

divVal(a, b: int): ref Value {
    if (b == 0) return ref Value.Err("#DIV/0!");
    return ref Value.Num(a / b);
}

addVal(v: ref Value, k: int): ref Value {
    pick x := v {
    Num => return ref Value.Num(x.n + k);
    Err => return v;
    }
}
