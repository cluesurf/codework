use vstd::prelude::*;

verus! {

pub fn owned_length(greeting: Vec<u8>) -> (len: usize)
    ensures
        len == greeting@.len(),
{
    let measure = move || -> (n: usize)
        ensures
            n == greeting@.len(),
    {
        greeting.len()
    };
    measure()
}

} // verus!

fn main() {
    let greeting = String::from("hello");
    let greet = move || format!("{greeting} world");
    assert_eq!(greet(), "hello world");
    // Accessing `greeting` after the move fails compilation (E0382).
}
