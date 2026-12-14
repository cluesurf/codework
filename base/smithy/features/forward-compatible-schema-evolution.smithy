$version: "2.0"

namespace example.users

// v1 clients read name="Ada" and safely skip newly added optional role
structure UserProfile {
    @required
    name: String

    // Added in v2 as optional for forward-compatible decoding
    role: String
}
