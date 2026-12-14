use std::rc::Rc;

#[derive(Debug, PartialEq, Eq)]
struct Node(&'static str);

fn main() {
    let strong_node = Rc::new(Node("cache"));
    let weak_node = Rc::downgrade(&strong_node);
    assert_eq!(weak_node.upgrade().as_deref(), Some(&Node("cache")));

    drop(strong_node);
    assert!(weak_node.upgrade().is_none());
    println!("after drop: {:?}", weak_node.upgrade());
}
