mod code;

use code::{EscrowState, create_escrow, fund, release, refund};

#[test]
fn test_release_flow_and_terminal_invariants() {
    let escrow = create_escrow('buyer', 'seller', 'arbiter', 500_u128);
    assert(escrow.state == EscrowState::Created, 'initial state');

    assert(release(escrow, 'buyer') == Result::Err('invalid_transition'), 'premature release');
    assert(fund(escrow, 'outsider', 500_u128) == Result::Err('unauthorized'), 'wrong funder');
    assert(fund(escrow, 'buyer', 499_u128) == Result::Err('invalid_amount'), 'wrong amount');

    let funded = fund(escrow, 'buyer', 500_u128).unwrap();
    assert(funded.state == EscrowState::Funded, 'funded state');
    assert(release(funded, 'seller') == Result::Err('unauthorized'), 'seller cannot release');

    let released = release(funded, 'buyer').unwrap();
    assert(released.state == EscrowState::Released, 'released state');
    assert(refund(released, 'arbiter') == Result::Err('invalid_transition'), 'terminal release');
}

#[test]
fn test_refund_flow() {
    let escrow = create_escrow('buyer', 'seller', 'arbiter', 250_u128);
    let funded = fund(escrow, 'buyer', 250_u128).unwrap();
    let refunded = refund(funded, 'arbiter').unwrap();
    assert(refunded.state == EscrowState::Refunded, 'refunded state');
    assert(release(refunded, 'buyer') == Result::Err('invalid_transition'), 'terminal refund');
}
