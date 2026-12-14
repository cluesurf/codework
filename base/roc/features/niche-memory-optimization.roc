module [OptionalBox, unwrap_or]

# Roc reuses the non-null pointer niche inside `Box U64` to encode `None`,
# keeping `OptionalBox` at 8 bytes with no extra discriminant byte.
OptionalBox : [Some (Box U64), None]

unwrap_or : OptionalBox, U64 -> U64
unwrap_or = |maybe, fallback|
    when maybe is
        Some(boxed) -> Box.unbox(boxed)
        None -> fallback

expect unwrap_or(Some(Box.box(42)), 0) == 42
expect unwrap_or(None, 0) == 0
