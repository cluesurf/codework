struct Wrapper<T>(T);

impl<T: PartialEq> PartialEq for Wrapper<T> {
    fn eq(&self, other: &Self) -> bool {
        self.0 == other.0
    }
}

struct Opaque;

fn main() {
    assert!(Wrapper(5) == Wrapper(5));
    assert!(Wrapper(5) != Wrapper(6));
    let _ = Wrapper(Opaque);
    // `Wrapper(Opaque) == Wrapper(Opaque)` fails compilation because `Opaque` is not `PartialEq`.
}
