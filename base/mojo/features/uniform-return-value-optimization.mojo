struct TrackedBuffer(Copyable, Movable):
    var tag: String
    var copies: Int

    fn __init__(out self, tag: String):
        self.tag = tag
        self.copies = 0

    fn __copyinit__(out self, existing: Self):
        self.tag = existing.tag
        self.copies = existing.copies + 1


fn make_buffer(tag: String) -> TrackedBuffer:
    # Mojo constructs the returned value directly in the caller's `out` slot.
    return TrackedBuffer(tag)


fn main():
    var item = make_buffer("alpha")
    print(item.tag, item.copies)
