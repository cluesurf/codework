module codework::escrow {
    const STATE_CREATED: u8 = 0;
    const STATE_FUNDED: u8 = 1;
    const STATE_RELEASED: u8 = 2;
    const STATE_REFUNDED: u8 = 3;

    const E_UNAUTHORIZED: u64 = 1;
    const E_INVALID_TRANSITION: u64 = 2;
    const E_INVALID_AMOUNT: u64 = 3;

    struct Escrow has store {
        buyer: address,
        seller: address,
        arbiter: address,
        amount: u64,
        state: u8,
    }

    public fun create(buyer: address, seller: address, arbiter: address, amount: u64): Escrow {
        Escrow {
            buyer,
            seller,
            arbiter,
            amount,
            state: STATE_CREATED,
        }
    }

    public fun state(escrow: &Escrow): u8 {
        escrow.state
    }

    public fun state_created(): u8 { STATE_CREATED }
    public fun state_funded(): u8 { STATE_FUNDED }
    public fun state_released(): u8 { STATE_RELEASED }
    public fun state_refunded(): u8 { STATE_REFUNDED }

    public fun fund(escrow: &mut Escrow, caller: address, deposit: u64) {
        assert!(escrow.state == STATE_CREATED, E_INVALID_TRANSITION);
        assert!(caller == escrow.buyer, E_UNAUTHORIZED);
        assert!(deposit == escrow.amount, E_INVALID_AMOUNT);
        escrow.state = STATE_FUNDED;
    }

    public fun release(escrow: &mut Escrow, caller: address) {
        assert!(escrow.state == STATE_FUNDED, E_INVALID_TRANSITION);
        assert!(caller == escrow.buyer || caller == escrow.arbiter, E_UNAUTHORIZED);
        escrow.state = STATE_RELEASED;
    }

    public fun refund(escrow: &mut Escrow, caller: address) {
        assert!(escrow.state == STATE_FUNDED, E_INVALID_TRANSITION);
        assert!(caller == escrow.seller || caller == escrow.arbiter, E_UNAUTHORIZED);
        escrow.state = STATE_REFUNDED;
    }

    public fun close(escrow: Escrow) {
        let Escrow { buyer: _, seller: _, arbiter: _, amount: _, state } = escrow;
        assert!(state == STATE_RELEASED || state == STATE_REFUNDED, E_INVALID_TRANSITION);
    }
}
