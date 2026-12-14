struct Ticket(u32);

fn redeem(ticket: Ticket) -> String {
    format!("redeemed-{}", ticket.0)
}

fn main() {
    let _unused = Ticket(1);
    let ticket = Ticket(42);
    println!("{}", redeem(ticket));
    // Calling `redeem(ticket)` a second time fails to compile (E0382: use of moved value).
}
