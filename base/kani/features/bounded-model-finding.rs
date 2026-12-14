// Model a 4-node directed graph where `next[node] < 4` is an edge (4 = no edge).
fn has_cycle(next: &[u8; 4]) -> bool {
    for start in 0..4 {
        let mut current = next[start];
        for _ in 0..4 {
            if current >= 4 { break; }
            if current as usize == start { return true; }
            current = next[current as usize];
        }
    }
    false
}

// Unconstrained 4-node graph: Kani finds a cyclic counterexample violating acyclicity.
#[kani::proof]
#[kani::unwind(6)]
#[kani::should_panic]
fn find_cycle_counterexample() {
    let next: [u8; 4] = kani::any();
    kani::assume(next.iter().all(|&target| target <= 4));
    assert!(!has_cycle(&next));
}

// Adding a topological order fact (`next[i] > i`) eliminates all cycles up to 4 nodes.
#[kani::proof]
#[kani::unwind(6)]
fn verify_acyclic_with_order_fact() {
    let next: [u8; 4] = kani::any();
    kani::assume((0..4).all(|node| next[node] > node as u8 && next[node] <= 4));
    assert!(!has_cycle(&next));
}
