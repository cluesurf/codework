module demo::storage_locations {
    use std::signer;
    use std::vector;

    struct ScoreBoard has key {
        scores: vector<u64>,
    }

    public fun init(account: &signer) {
        move_to(account, ScoreBoard { scores: vector[10] });
    }

    public fun update_persistent(owner: address) acquires ScoreBoard {
        let board = borrow_global_mut<ScoreBoard>(owner);
        board.scores[0] = 99;
    }

    public fun preview_copy(owner: address, input: &vector<u64>): u64 acquires ScoreBoard {
        let board = borrow_global<ScoreBoard>(owner);
        let mut scores_copy = board.scores;
        scores_copy[0] = if (vector::length(input) > 0) { input[0] } else { 50 };
        scores_copy[0]
    }

    #[test(owner = @0x1)]
    fun test_storage_vs_memory(owner: &signer) acquires ScoreBoard {
        init(owner);
        let addr = signer::address_of(owner);
        assert!(preview_copy(addr, &vector::empty<u64>()) == 50, 0);
        assert!(borrow_global<ScoreBoard>(addr).scores[0] == 10, 1);
        update_persistent(addr);
        assert!(borrow_global<ScoreBoard>(addr).scores[0] == 99, 2);
    }
}
