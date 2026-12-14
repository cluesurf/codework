$version: "2.0"

namespace example.events

@mixin
structure Timestamped {
    @required
    yearTag: String = "[2026]"
}

structure Note with [Timestamped] {
    @required
    body: String
}

structure Alert with [Timestamped] {
    @required
    disk: String
}
