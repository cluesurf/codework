// Rustus lowers validators to Plutus V3 UPLC evaluated on the Scalus JVM/CEK runtime,
// whose tracing GC retains reachable closures and reclaims unreachable cycles.
#[derive(Debug, Clone, rustus::ToData, rustus::FromData)]
pub struct Node {
    pub label: String,
    pub next: Option<Box<Node>>,
}

#[rustus::compile]
pub fn chain_tail_label() -> String {
    let tail = Node { label: String::from("tail"), next: None };
    let middle = Node { label: String::from("middle"), next: Some(Box::new(tail)) };
    let head = Node { label: String::from("head"), next: Some(Box::new(middle)) };
    let _orphan = (String::from("orphanA"), String::from("orphanB"));
    head.next.unwrap().next.unwrap().label
}
