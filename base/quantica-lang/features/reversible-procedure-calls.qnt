// Reversible procedures invert structurally via adjoint with zero history log.
circuit fib_step(mut a: int, mut b: int) -> (int, int) {
    a += b;
    swap(a, b);
    return (a, b);
}

fn main() {
    let mut state: (int, int) = (0, 1);
    state = fib_step(state.0, state.1);
    state = fib_step(state.0, state.1);
    print(state);

    // Uncall twice in reverse to restore (0, 1).
    state = adjoint fib_step(state.0, state.1);
    state = adjoint fib_step(state.0, state.1);
    print(state);
}
