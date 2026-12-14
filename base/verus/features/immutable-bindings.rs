use vstd::prelude::*;

verus! {

pub fn next_port_number() -> (next_port: u16)
    ensures
        next_port == 8081,
{
    let port: u16 = 8080;
    let next_port: u16 = port + 1;
    // Reassigning `port = 9090;` is rejected at compile time (E0384).
    next_port
}

} // verus!

fn main() {
    assert_eq!(next_port_number(), 8081);
}
