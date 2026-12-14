#[derive(Copy, Drop, PartialEq)]
pub enum EscrowState {
    Created,
    Funded,
    Released,
    Refunded,
}

#[derive(Copy, Drop, PartialEq)]
pub struct Escrow {
    pub buyer: felt252,
    pub seller: felt252,
    pub arbiter: felt252,
    pub amount: u128,
    pub state: EscrowState,
}

pub fn create_escrow(
    buyer: felt252,
    seller: felt252,
    arbiter: felt252,
    amount: u128,
) -> Escrow {
    Escrow {
        buyer,
        seller,
        arbiter,
        amount,
        state: EscrowState::Created,
    }
}

pub fn fund(escrow: Escrow, caller: felt252, deposit: u128) -> Result<Escrow, felt252> {
    if escrow.state != EscrowState::Created {
        return Result::Err('invalid_transition');
    }
    if caller != escrow.buyer {
        return Result::Err('unauthorized');
    }
    if deposit != escrow.amount {
        return Result::Err('invalid_amount');
    }
    Result::Ok(Escrow { state: EscrowState::Funded, ..escrow })
}

pub fn release(escrow: Escrow, caller: felt252) -> Result<Escrow, felt252> {
    if escrow.state != EscrowState::Funded {
        return Result::Err('invalid_transition');
    }
    if caller != escrow.buyer && caller != escrow.arbiter {
        return Result::Err('unauthorized');
    }
    Result::Ok(Escrow { state: EscrowState::Released, ..escrow })
}

pub fn refund(escrow: Escrow, caller: felt252) -> Result<Escrow, felt252> {
    if escrow.state != EscrowState::Funded {
        return Result::Err('invalid_transition');
    }
    if caller != escrow.seller && caller != escrow.arbiter {
        return Result::Err('unauthorized');
    }
    Result::Ok(Escrow { state: EscrowState::Refunded, ..escrow })
}
