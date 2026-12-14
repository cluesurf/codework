module demo::associative_arrays {
    use sui::vec_map::{Self, VecMap};

    public fun build_scores(): VecMap<vector<u8>, u64> {
        let mut scores = vec_map::empty<vector<u8>, u64>();
        vec_map::insert(&mut scores, b"ada", 95);
        vec_map::insert(&mut scores, b"lin", 88);
        vec_map::insert(&mut scores, b"sam", 91);
        *vec_map::get_mut(&mut scores, &b"lin") = 92;
        scores
    }

    public fun lookup_updated_score(name: vector<u8>): u64 {
        let scores = build_scores();
        *vec_map::get(&scores, &name)
    }

    #[test]
    fun test_associative_arrays() {
        assert!(lookup_updated_score(b"lin") == 92, 0);
        assert!(lookup_updated_score(b"ada") == 95, 1);
    }
}
