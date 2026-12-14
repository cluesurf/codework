mod code;

use code::{
    STATE_CREATED,
    STATE_FUNDED,
    STATE_RELEASED,
    STATE_REFUNDED,
    create_escrow,
    fund,
    release,
    refund,
};

fn main(buyer: Field, seller: Field, arbiter: Field, amount: u64) -> pub u8 {
    let created = create_escrow(buyer, seller, arbiter, amount);
    let funded = fund(created, buyer, amount);
    let released = release(funded, buyer);
    released.state
}

#[test]
fn test_release_flow() {
    let escrow = create_escrow(1, 2, 3, 500);
    assert(escrow.state == STATE_CREATED);
    let funded = fund(escrow, 1, 500);
    assert(funded.state == STATE_FUNDED);
    let released = release(funded, 1);
    assert(released.state == STATE_RELEASED);
}

#[test]
fn test_refund_flow() {
    let escrow = create_escrow(1, 2, 3, 250);
    let funded = fund(escrow, 1, 250);
    let refunded = refund(funded, 3);
    assert(refunded.state == STATE_REFUNDED);
}

#[test(should_fail_with = "unauthorized")]
fn test_rejects_seller_release() {
    let escrow = create_escrow(1, 2, 3, 500);
    let funded = fund(escrow, 1, 500);
    let _ = release(funded, 2);
}

#[test(should_fail_with = "invalid_transition")]
fn test_rejects_post_terminal_refund() {
    let escrow = create_escrow(1, 2, 3, 500);
    let funded = fund(escrow, 1, 500);
    let released = release(funded, 1);
    let _ = refund(released, 3);
}
