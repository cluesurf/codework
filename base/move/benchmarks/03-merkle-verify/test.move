#[test_only]
module codework::merkle_verify_tests {
    use std::hash;
    use std::vector;
    use codework::merkle_verify;

    #[test]
    fun test_depth4_merkle_inclusion_and_tampering() {
        let leaves = vector::empty<vector<u8>>();
        let i: u8 = 0;
        while (i < 16) {
            let seed = b"leaf-";
            vector::push_back(&mut seed, i);
            vector::push_back(&mut leaves, hash::sha2_256(seed));
            i = i + 1;
        };

        let level1 = vector::empty<vector<u8>>();
        let j = 0;
        while (j < 8) {
            let h = merkle_verify::hash_pair(
                vector::borrow(&leaves, 2 * j),
                vector::borrow(&leaves, 2 * j + 1),
            );
            vector::push_back(&mut level1, h);
            j = j + 1;
        };

        let level2 = vector::empty<vector<u8>>();
        let k = 0;
        while (k < 4) {
            let h = merkle_verify::hash_pair(
                vector::borrow(&level1, 2 * k),
                vector::borrow(&level1, 2 * k + 1),
            );
            vector::push_back(&mut level2, h);
            k = k + 1;
        };

        let l3_0 = merkle_verify::hash_pair(vector::borrow(&level2, 0), vector::borrow(&level2, 1));
        let l3_1 = merkle_verify::hash_pair(vector::borrow(&level2, 2), vector::borrow(&level2, 3));
        let root = merkle_verify::hash_pair(&l3_0, &l3_1);

        let proof = vector::empty<vector<u8>>();
        vector::push_back(&mut proof, *vector::borrow(&leaves, 4));
        vector::push_back(&mut proof, *vector::borrow(&level1, 3));
        vector::push_back(&mut proof, *vector::borrow(&level2, 0));
        vector::push_back(&mut proof, l3_1);

        assert!(merkle_verify::verify(&root, *vector::borrow(&leaves, 5), &proof, 5), 0);
        assert!(!merkle_verify::verify(&root, *vector::borrow(&leaves, 6), &proof, 5), 1);
        assert!(!merkle_verify::verify(&root, *vector::borrow(&leaves, 5), &proof, 4), 2);

        let bad_sibling = vector::borrow_mut(&mut proof, 2);
        let first_byte = vector::borrow_mut(bad_sibling, 0);
        *first_byte = *first_byte ^ 1;
        assert!(!merkle_verify::verify(&root, *vector::borrow(&leaves, 5), &proof, 5), 3);
    }
}
