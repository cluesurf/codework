pub global STATE_CREATED: u8 = 0;
pub global STATE_FUNDED: u8 = 1;
pub global STATE_RELEASED: u8 = 2;
pub global STATE_REFUNDED: u8 = 3;

pub struct Escrow {
    pub buyer: Field,
    pub seller: Field,
    pub arbiter: Field,
    pub amount: u64,
    pub state: u8,
}

pub fn create_escrow(buyer: Field, seller: Field, arbiter: Field, amount: u64) -> Escrow {
    Escrow {
        buyer,
        seller,
        arbiter,
        amount,
        state: STATE_CREATED,
    }
}

pub fn fund(mut escrow: Escrow, caller: Field, deposit: u64) -> Escrow {
    assert(escrow.state == STATE_CREATED, "invalid_transition");
    assert(caller == escrow.buyer, "unauthorized");
    assert(deposit == escrow.amount, "invalid_amount");
    escrow.state = STATE_FUNDED;
    escrow
}

pub fn release(mut escrow: Escrow, caller: Field) -> Escrow {
    assert(escrow.state == STATE_FUNDED, "invalid_transition");
    assert((caller == escrow.buyer) | (caller == escrow.arbiter), "unauthorized");
    escrow.state = STATE_RELEASED;
    escrow
}

pub fn refund(mut escrow: Escrow, caller: Field) -> Escrow {
    assert(escrow.state == STATE_FUNDED, "invalid_transition");
    assert((caller == escrow.seller) | (caller == escrow.arbiter), "unauthorized");
    escrow.state = STATE_REFUNDED;
    escrow
}
