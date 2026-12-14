use vstd::prelude::*;

verus! {

pub fn greeting_text() -> (text: &'static str)
    ensures
        text@.len() == 15,
{
    let greeting = "Hello, \"world\"\n";
    greeting
}

} // verus!

fn main() {
    let text = greeting_text();
    assert_eq!(text.len(), 15);
    assert!(text.ends_with('\n'));
}
