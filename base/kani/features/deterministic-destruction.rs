use std::cell::RefCell;

struct ScopeGuard<'a> {
    name: &'static str,
    log: &'a RefCell<Vec<String>>,
}

impl Drop for ScopeGuard<'_> {
    fn drop(&mut self) {
        self.log.borrow_mut().push(format!("drop:{}", self.name));
    }
}

#[kani::proof]
fn verify_deterministic_destruction() {
    let log = RefCell::new(Vec::new());
    {
        let _outer = ScopeGuard { name: "outer", log: &log };
        {
            let _inner = ScopeGuard { name: "inner", log: &log };
        }
    }
    assert_eq!(*log.borrow(), vec!["drop:inner", "drop:outer"]);
}
