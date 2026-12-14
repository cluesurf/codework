module [TrackedBuffer, share_and_release]

TrackedBuffer : { label : Str, bytes : List U8 }

# Roc inserts automatic reference-count retains when `first` is shared with
# `second` and releases the buffer deterministically once `second` exits scope.
share_and_release : Str -> (Str, U64)
share_and_release = |label|
    first : TrackedBuffer
    first = { label, bytes: Str.to_utf8(label) }
    second = first
    (second.label, List.len(second.bytes))

expect share_and_release("alpha") == ("alpha", 5)
