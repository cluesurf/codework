use std::cell::RefCell;
use std::panic::{catch_unwind, AssertUnwindSafe};

struct MockLock<'a>(&'a RefCell<Vec<&'static str>>);

impl<'a> MockLock<'a> {
    fn acquire(log: &'a RefCell<Vec<&'static str>>) -> Self {
        log.borrow_mut().push("acquired");
        Self(log)
    }
}

impl Drop for MockLock<'_> {
    fn drop(&mut self) { self.0.borrow_mut().push("released"); }
}

fn main() {
    let log = RefCell::new(Vec::new());
    {
        let _guard = MockLock::acquire(&log);
        log.borrow_mut().push("work");
    }
    assert_eq!(*log.borrow(), vec!["acquired", "work", "released"]);
    log.borrow_mut().clear();
    let _ = catch_unwind(AssertUnwindSafe(|| { let _guard = MockLock::acquire(&log); panic!("fail"); }));
    assert_eq!(*log.borrow(), vec!["acquired", "released"]);
}
