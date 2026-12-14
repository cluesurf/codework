@fieldwise_init
struct Ticket(Movable):
    var id: Int


fn redeem(var ticket: Ticket) -> String:
    return t"redeemed-{ticket.id}"


fn main():
    var unused = Ticket(1)
    _ = unused
    var ticket = Ticket(42)
    print(redeem(ticket^))
    # Calling `redeem(ticket^)` again fails at compile time (use of moved value).
