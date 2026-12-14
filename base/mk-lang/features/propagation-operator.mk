error NotFound

LookupId(name: str): NotFound!int {
    if name == "ada" {
        return 1
    }
    fail NotFound
}

LookupRole(id: int): NotFound!str {
    if id == 1 {
        return "admin"
    }
    fail NotFound
}

ResolveRole(name: str): NotFound!str {
    id := try LookupId(name)
    return try LookupRole(id)
}
