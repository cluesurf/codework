use std::sync::{Arc, Mutex};

struct TrackedBuffer {
    label: &'static str,
    log: Arc<Mutex<Vec<String>>>,
}

impl Drop for TrackedBuffer {
    fn drop(&mut self) {
        self.log.lock().unwrap().push(format!("deinit:{}", self.label));
    }
}

fn main() {
    let log = Arc::new(Mutex::new(Vec::new()));
    let first = Arc::new(TrackedBuffer { label: "alpha", log: Arc::clone(&log) });
    let second = Arc::clone(&first);
    drop(first);
    assert!(log.lock().unwrap().is_empty());
    drop(second);
    assert_eq!(*log.lock().unwrap(), vec!["deinit:alpha"]);
    println!("{:?}", log.lock().unwrap());
}
