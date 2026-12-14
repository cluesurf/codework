#[test_only]
module codework::escrow_tests {
    use codework::escrow;

    #[test]
    fun test_release_flow() {
        let e = escrow::create(@0x1, @0x2, @0x3, 500);
        assert!(escrow::state(&e) == escrow::state_created(), 0);
        escrow::fund(&mut e, @0x1, 500);
        assert!(escrow::state(&e) == escrow::state_funded(), 1);
        escrow::release(&mut e, @0x1);
        assert!(escrow::state(&e) == escrow::state_released(), 2);
        escrow::close(e);
    }

    #[test]
    fun test_refund_flow() {
        let e = escrow::create(@0x1, @0x2, @0x3, 250);
        escrow::fund(&mut e, @0x1, 250);
        escrow::refund(&mut e, @0x3);
        assert!(escrow::state(&e) == escrow::state_refunded(), 0);
        escrow::close(e);
    }

    #[test]
    #[expected_failure(abort_code = 1, location = codework::escrow)]
    fun test_rejects_unauthorized_release() {
        let e = escrow::create(@0x1, @0x2, @0x3, 500);
        escrow::fund(&mut e, @0x1, 500);
        escrow::release(&mut e, @0x2);
        escrow::close(e);
    }

    #[test]
    #[expected_failure(abort_code = 2, location = codework::escrow)]
    fun test_rejects_transition_after_terminal_release() {
        let e = escrow::create(@0x1, @0x2, @0x3, 500);
        escrow::fund(&mut e, @0x1, 500);
        escrow::release(&mut e, @0x1);
        escrow::refund(&mut e, @0x3);
        escrow::close(e);
    }
}
