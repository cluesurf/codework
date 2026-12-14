use std::collections::HashMap;

fn main() {
    let mut scores = HashMap::from([("ada", 95), ("lin", 88), ("sam", 91)]);
    scores.insert("lin", 92);
    assert_eq!(scores["lin"], 92);
    assert_eq!(scores["ada"], 95);
    println!("lin={} ada={}", scores["lin"], scores["ada"]);
}
