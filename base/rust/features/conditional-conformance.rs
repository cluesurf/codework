struct Wrapper<T>(T);

impl<T: PartialEq> PartialEq for Wrapper<T> {
    fn eq(&self, other: &Self) -> bool {
        self.0 == other.0
    }
}

struct Opaque;

fn main() {
    let _a = Wrapper(Opaque);
    // Wrapper(Opaque) == Wrapper(Opaque) fails to compile because Opaque is not PartialEq.
    println!("{} {}", Wrapper(5) == Wrapper(5), Wrapper(5) == Wrapper(6));
}
