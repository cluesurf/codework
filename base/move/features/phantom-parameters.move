module demo::phantom_parameters {
    public struct UserTag {}
    public struct OrderTag {}

    public struct TaggedId<phantom Tag> has copy, drop {
        value: u64,
    }

    public fun find_user(id: TaggedId<UserTag>): u64 {
        id.value
    }

    #[test]
    fun test_phantom_parameters() {
        let user_id: TaggedId<UserTag> = TaggedId { value: 7 };
        let _order_id: TaggedId<OrderTag> = TaggedId { value: 7 };
        // `find_user(_order_id)` is rejected at compile time with zero runtime overhead.
        assert!(find_user(user_id) == 7, 0);
    }
}
