use std::marker::PhantomPinned;
use std::pin::Pin;

struct SelfRef {
    text: String,
    _pin: PhantomPinned,
}

impl SelfRef {
    fn new(text: &str) -> Pin<Box<Self>> {
        Box::pin(Self { text: String::from(text), _pin: PhantomPinned })
    }
    fn text(self: Pin<&Self>) -> &str {
        &self.get_ref().text
    }
}

fn main() {
    let pinned = SelfRef::new("abc");
    // Safe `std::mem::swap` is rejected because `SelfRef` is `!Unpin`.
    println!("{}", pinned.as_ref().text());
}
