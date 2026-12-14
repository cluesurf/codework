circuit apply_controlled_flip(flip_control: bool) -> bit {
    let q = alloc_qubits(2);
    if flip_control {
        X(q[0]);
    }
    controlled X([q[0]], q[1]);
    let outcome: bit = measure(q[1]);
    reset(q[0]);
    reset(q[1]);
    free_qubits(q);
    return outcome;
}

fn main() {
    print((apply_controlled_flip(false), apply_controlled_flip(true)));
}
