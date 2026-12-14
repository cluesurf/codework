trait Comparable<Other = Self> {
    fn compare_to(&self, other: &Other) -> i32;
}

#[derive(Debug, PartialEq, Eq)]
struct Version {
    major: u32,
    minor: u32,
}

impl Comparable<Version> for Version {
    fn compare_to(&self, other: &Version) -> i32 {
        (self.major, self.minor).cmp(&(other.major, other.minor)) as i32
    }
}

fn maximum<T: Comparable<T>>(first: T, second: T) -> T {
    if first.compare_to(&second) >= 0 { first } else { second }
}

fn main() {
    let newer = maximum(Version { major: 1, minor: 9 }, Version { major: 2, minor: 1 });
    let equal = maximum(Version { major: 3, minor: 0 }, Version { major: 3, minor: 0 });
    assert_eq!(newer, Version { major: 2, minor: 1 });
    assert_eq!(equal, Version { major: 3, minor: 0 });
    println!("{newer:?}");
}
