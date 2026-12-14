// `nargo compile` emits portable ACIR + Brillig bytecode (`target/hello.json`).
// `nargo execute` runs unconstrained functions on the managed Brillig VM.
unconstrained fn hello() {
    println("Hello, Ada!");
}

fn main() {
    // Safety: hello only prints diagnostic output with no circuit witness impact.
    unsafe {
        hello();
    }
}
