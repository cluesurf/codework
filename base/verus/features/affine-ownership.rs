use vstd::prelude::*;

verus! {

pub struct Ticket {
    pub id: u64,
}

pub fn consume_ticket(ticket: Ticket) -> (id: u64)
    ensures
        id == ticket.id,
{
    ticket.id
}

pub fn discard_unused() {
    let _unused = Ticket { id: 99 };
    // Affine ownership permits dropping an unused `Ticket` implicitly.
}

} // verus!

pub fn redeem(ticket: Ticket) -> String {
    format!("redeemed-{}", consume_ticket(ticket))
}

fn main() {
    let ticket = Ticket { id: 42 };
    assert_eq!(redeem(ticket), "redeemed-42");
    // Calling `redeem(ticket)` again fails compilation (E0382: use of moved value).
}
