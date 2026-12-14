nickname := nil

displayName := method(name,
    if(name isNil, "guest", name)
)

displayName(nickname) println // guest
displayName("Ada") println    // Ada
displayName("") println       // "" (distinct from nil)
