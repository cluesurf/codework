struct TrackedBuffer {
    tag: u8[:],
    copies: i32,
    moves: i32,
}

fn makeBuffer(tag: u8[:]) -> TrackedBuffer {
    // Constructed directly into the caller's inline data-stack slot.
    return TrackedBuffer { tag, 0, 0 };
}

fn main() {
    let item = makeBuffer("alpha");
    print(item.tag, " copies=", item.copies); // alpha copies=0
}
