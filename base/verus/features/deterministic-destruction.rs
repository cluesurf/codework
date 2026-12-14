use std::cell::RefCell;
use vstd::prelude::*;

verus! {

pub open spec fn expected_drop_order() -> Seq<&'static str> {
    seq!["drop:inner", "drop:outer"]
}

} // verus!

pub struct ScopeGuard<'a> {
    name: &'static str,
    log: &'a RefCell<Vec<String>>,
}

impl<'a> ScopeGuard<'a> {
    pub fn new(name: &'static str, log: &'a RefCell<Vec<String>>) -> Self {
        ScopeGuard { name, log }
    }
}

impl Drop for ScopeGuard<'_> {
    fn drop(&mut self) {
        self.log.borrow_mut().push(format!("drop:{}", self.name));
    }
}

fn main() {
    let log = RefCell::new(Vec::new());
    {
        let _outer = ScopeGuard::new("outer", &log);
        {
            let _inner = ScopeGuard::new("inner", &log);
        }
    }
    assert_eq!(*log.borrow(), vec!["drop:inner", "drop:outer"]);
}
