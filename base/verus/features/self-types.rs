use vstd::prelude::*;

verus! {

pub trait Named {
    fn name(&self) -> &'static str;
}

pub trait Tagged: Named {
    fn tag_length(&self) -> usize {
        self.name().len()
    }
}

pub struct Service(pub &'static str);

impl Named for Service {
    fn name(&self) -> &'static str {
        self.0
    }
}

impl Tagged for Service {}

} // verus!

pub trait Loggable: Named {
    fn format_log(&self) -> String {
        format!("[{}] ready", self.name())
    }
}

impl Loggable for Service {}

// Implementing `Loggable` without `Named` is rejected at compile time (E0277).
fn main() {
    assert_eq!(Service("api").format_log(), "[api] ready");
}
