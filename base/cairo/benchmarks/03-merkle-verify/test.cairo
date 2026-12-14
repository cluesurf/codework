mod code;

use code::{hash_pair, verify_merkle_proof};

#[test]
fn test_depth4_poseidon_merkle_verification() {
    let mut leaves: Array<felt252> = array![];
    let mut i: u32 = 0;
    while i < 16_u32 {
        leaves.append(hash_pair('leaf', i.into()));
        i += 1_u32;
    };

    let mut level1: Array<felt252> = array![];
    let mut j: u32 = 0;
    while j < 8_u32 {
        level1.append(hash_pair(*leaves.at(2_u32 * j), *leaves.at(2_u32 * j + 1_u32)));
        j += 1_u32;
    };

    let mut level2: Array<felt252> = array![];
    let mut k: u32 = 0;
    while k < 4_u32 {
        level2.append(hash_pair(*level1.at(2_u32 * k), *level1.at(2_u32 * k + 1_u32)));
        k += 1_u32;
    };

    let l3_0 = hash_pair(*level2.at(0), *level2.at(1));
    let l3_1 = hash_pair(*level2.at(2), *level2.at(3));
    let root = hash_pair(l3_0, l3_1);

    let proof = array![*leaves.at(4), *level1.at(3), *level2.at(0), l3_1];
    assert(verify_merkle_proof(root, *leaves.at(5), proof.span(), 5_u32), 'valid proof');
    assert(!verify_merkle_proof(root, *leaves.at(6), proof.span(), 5_u32), 'wrong leaf');
    assert(!verify_merkle_proof(root, *leaves.at(5), proof.span(), 4_u32), 'wrong index');

    let tampered = array![*leaves.at(4), *level1.at(3), *level2.at(0) + 1, l3_1];
    assert(!verify_merkle_proof(root, *leaves.at(5), tampered.span(), 5_u32), 'tampered proof');
}
