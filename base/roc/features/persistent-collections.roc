module [derive_version]

derive_version : List I64, I64 -> (List I64, List I64)
derive_version = |base, extra|
    next = List.append(base, extra)
    (base, next)

expect derive_version([1, 2, 3], 4) == ([1, 2, 3], [1, 2, 3, 4])
