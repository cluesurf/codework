JsonBag := Object clone do(
    entries ::= nil

    with := method(map,
        self clone setEntries(map)
    )

    forward := method(
        key := call message name
        entries at(key)
    )
)

settings := Map clone atPut("host", "localhost")
bag := JsonBag with(settings)
bag host println    // localhost
bag missing println // nil
