circuit sample_superposition() -> bit {
    let mut result: bit = 0;
    {
        let q = alloc_qubits(1);
        H(q[0]);
        result = measure(q[0]);
        reset(q[0]);
        free_qubits(q);
    }
    return result;
}

fn main() {
    print(sample_superposition());
}
