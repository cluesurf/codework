struct Box<T>(T);
struct Opaque;

impl<T: PartialEq> PartialEq for Box<T> {
    fn eq(&self, other: &Self) -> bool {
        self.0 == other.0
    }
}

#[kani::proof]
fn verify_conditional_conformance() {
    let _opaque = Box(Opaque);
    // `Box(Opaque) == Box(Opaque)` fails compilation because `Opaque: !PartialEq`.
    assert!(Box(5) == Box(5));
    assert!(Box(5) != Box(6));
}
