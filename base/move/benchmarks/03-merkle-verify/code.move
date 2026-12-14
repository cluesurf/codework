module codework::merkle_verify {
    use std::hash;
    use std::vector;

    public fun hash_pair(left: &vector<u8>, right: &vector<u8>): vector<u8> {
        let combined = vector::empty<u8>();
        let i = 0;
        let left_len = vector::length(left);
        while (i < left_len) {
            vector::push_back(&mut combined, *vector::borrow(left, i));
            i = i + 1;
        };
        let j = 0;
        let right_len = vector::length(right);
        while (j < right_len) {
            vector::push_back(&mut combined, *vector::borrow(right, j));
            j = j + 1;
        };
        hash::sha2_256(combined)
    }

    public fun compute_root(
        leaf: vector<u8>,
        proof: &vector<vector<u8>>,
        index: u64,
    ): vector<u8> {
        let current = leaf;
        let cursor = index;
        let depth = vector::length(proof);
        let level = 0;
        while (level < depth) {
            let sibling = vector::borrow(proof, level);
            if ((cursor & 1) == 0) {
                current = hash_pair(&current, sibling);
            } else {
                current = hash_pair(sibling, &current);
            };
            cursor = cursor >> 1;
            level = level + 1;
        };
        current
    }

    public fun verify(
        root: &vector<u8>,
        leaf: vector<u8>,
        proof: &vector<vector<u8>>,
        index: u64,
    ): bool {
        &compute_root(leaf, proof, index) == root
    }
}
