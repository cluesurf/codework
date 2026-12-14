use core::poseidon::poseidon_hash_span;

pub fn hash_pair(left: felt252, right: felt252) -> felt252 {
    poseidon_hash_span(array![left, right].span())
}

pub fn compute_root(leaf: felt252, proof: Span<felt252>, index: u32) -> felt252 {
    let mut current = leaf;
    let mut cursor = index;
    let mut level: u32 = 0;
    let depth = proof.len();

    while level < depth {
        let sibling = *proof.at(level);
        if (cursor % 2_u32) == 0_u32 {
            current = hash_pair(current, sibling);
        } else {
            current = hash_pair(sibling, current);
        }
        cursor /= 2_u32;
        level += 1_u32;
    };
    current
}

pub fn verify_merkle_proof(
    root: felt252,
    leaf: felt252,
    proof: Span<felt252>,
    index: u32,
) -> bool {
    compute_root(leaf, proof, index) == root
}
