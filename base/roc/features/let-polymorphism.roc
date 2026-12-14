module [pair_identity]

pair_identity : {} -> (I64, Str)
pair_identity = |{}|
    # Local binding `id` is generalized and instantiated at both I64 and Str.
    id = |x| x
    (id(42), id("ok"))

expect pair_identity({}) == (42, "ok")
