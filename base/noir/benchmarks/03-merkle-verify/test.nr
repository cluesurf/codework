mod code;

use code::{hash_pair, verify_merkle_proof};

fn main(root: pub Field, leaf: Field, proof: [Field; 4], index: u32) {
    assert(verify_merkle_proof(root, leaf, proof, index));
}

#[test]
fn test_depth4_merkle_inclusion_and_tampering() {
    let mut leaves: [Field; 16] = [0; 16];
    for i in 0..16 {
        leaves[i] = hash_pair(100, i as Field);
    }

    let mut level1: [Field; 8] = [0; 8];
    for i in 0..8 {
        level1[i] = hash_pair(leaves[2 * i], leaves[2 * i + 1]);
    }

    let mut level2: [Field; 4] = [0; 4];
    for i in 0..4 {
        level2[i] = hash_pair(level1[2 * i], level1[2 * i + 1]);
    }

    let l3_0 = hash_pair(level2[0], level2[1]);
    let l3_1 = hash_pair(level2[2], level2[3]);
    let root = hash_pair(l3_0, l3_1);

    let proof = [leaves[4], level1[3], level2[0], l3_1];
    assert(verify_merkle_proof(root, leaves[5], proof, 5));
    assert(!verify_merkle_proof(root, leaves[6], proof, 5));
    assert(!verify_merkle_proof(root, leaves[5], proof, 4));

    let tampered = [leaves[4], level1[3], level2[0] + 1, l3_1];
    assert(!verify_merkle_proof(root, leaves[5], tampered, 5));
}
