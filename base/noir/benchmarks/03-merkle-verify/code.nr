use std::hash::pedersen_hash;

pub fn hash_pair(left: Field, right: Field) -> Field {
    pedersen_hash([left, right])
}

pub fn compute_root<let DEPTH: u32>(
    leaf: Field,
    proof: [Field; DEPTH],
    index: u32,
) -> Field {
    let mut current = leaf;
    let mut cursor = index;
    for level in 0..DEPTH {
        let sibling = proof[level];
        if (cursor & 1) == 0 {
            current = hash_pair(current, sibling);
        } else {
            current = hash_pair(sibling, current);
        }
        cursor = cursor >> 1;
    }
    current
}

pub fn verify_merkle_proof<let DEPTH: u32>(
    root: Field,
    leaf: Field,
    proof: [Field; DEPTH],
    index: u32,
) -> bool {
    compute_root(leaf, proof, index) == root
}
