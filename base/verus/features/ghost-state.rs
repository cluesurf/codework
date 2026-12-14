use vstd::prelude::*;

verus! {

pub struct BoundedStack {
    pub items: Vec<i64>,
    pub history: Ghost<Seq<i64>>,
}

impl BoundedStack {
    pub open spec fn wf(&self) -> bool {
        self.items@ == self.history@
    }

    pub fn new() -> (stack: Self)
        ensures
            stack.wf(),
            stack.history@.len() == 0,
    {
        BoundedStack { items: Vec::new(), history: Ghost(Seq::empty()) }
    }

    pub fn push(&mut self, value: i64)
        requires
            old(self).wf(),
        ensures
            self.wf(),
            self.history@ == old(self).history@.push(value),
            self.items@.last() == self.history@.last(),
    {
        self.items.push(value);
        proof {
            self.history@ = self.history@.push(value);
        }
    }
}

} // verus!

fn main() {
    let mut stack = BoundedStack::new();
    stack.push(10);
    assert_eq!(stack.items.last().copied(), Some(10));
}
