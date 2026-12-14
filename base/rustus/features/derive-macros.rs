#[derive(Debug, Clone, PartialEq, Eq, rustus::ToData, rustus::FromData)]
pub struct User {
    pub name: String,
    pub role: String,
}

fn main() {
    let first = User { name: String::from("Ada"), role: String::from("signer") };
    let second = User { name: String::from("Ada"), role: String::from("signer") };
    assert_eq!(first, second);
    assert!(format!("{:?}", first).contains("Ada"));
}
