module demo::affine_ownership {
    // Having `drop` without `copy` makes `Ticket` affine: used at most once, discardable.
    public struct Ticket has drop {
        id: u64,
    }

    public fun redeem(ticket: Ticket): u64 {
        let Ticket { id } = ticket;
        id
    }

    #[test]
    fun test_affine_ownership() {
        let unused = Ticket { id: 1 };
        let _ = unused;

        let ticket = Ticket { id: 42 };
        assert!(redeem(ticket) == 42, 0);
        // Reusing `ticket` after moving it into `redeem` fails at compile time.
    }
}
