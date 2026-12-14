module demo::structural_equality {
    public struct Node has copy, drop {
        label: vector<u8>,
        children: vector<u64>,
    }

    #[test]
    fun test_structural_equality() {
        let first = Node { label: b"a", children: vector[1, 2] };
        let second = Node { label: b"a", children: vector[1, 2] };
        let third = Node { label: b"a", children: vector[1, 3] };

        assert!(first == second, 0);
        assert!(first != third, 1);
    }
}
