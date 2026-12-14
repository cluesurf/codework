gate rotate_z(angle: float, target: qubit) {
    RZ(angle, target);
}

circuit verify_adjoint() -> bit {
    let q = alloc_qubits(1);
    rotate_z(pi / 4.0, q[0]);
    adjoint rotate_z(pi / 4.0, q[0]);
    // Applying adjoint to an operation containing measure is a compile-time error.
    let outcome: bit = measure(q[0]);
    free_qubits(q);
    return outcome;
}

fn main() {
    print(verify_adjoint());
}
