func contextualDemo(_ value: Int) -> Int {
    let get = value * 2
    var doubled: Int {
        get {
            return get
        }
    }
    return doubled
}

print(contextualDemo(5))
