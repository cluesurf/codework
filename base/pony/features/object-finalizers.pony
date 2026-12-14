use @puts[I32](str: Pointer[U8] tag)

class ResourceHandle
  let _label: String

  new create(label: String) =>
    _label = label

  // `_final` must be `box`, take no arguments, and send no actor messages.
  fun _final() =>
    @puts("released".cstring())

primitive Lifecycle
  fun allocate_temporary() =>
    let handle = ResourceHandle("temp")
    _ = handle

actor Main
  new create(env: Env) =>
    Lifecycle.allocate_temporary()
