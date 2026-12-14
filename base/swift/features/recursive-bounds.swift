protocol Orderable {
    func compareTo(_ other: Self) -> Int
}

struct Version: Orderable {
    let major: Int
    let minor: Int

    func compareTo(_ other: Version) -> Int {
        if major != other.major { return major - other.major }
        return minor - other.minor
    }
}

func maximum<T: Orderable>(_ first: T, _ second: T) -> T {
    first.compareTo(second) >= 0 ? first : second
}

print(maximum(Version(major: 1, minor: 9), Version(major: 2, minor: 1)))
print(maximum(Version(major: 3, minor: 0), Version(major: 3, minor: 0)))
