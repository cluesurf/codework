@dynamicMemberLookup
struct JsonBag {
    let storage: [String: String]

    subscript(dynamicMember key: String) -> String? {
        storage[key]
    }
}

let bag = JsonBag(storage: ["host": "localhost"])
print(bag.host ?? "none")
print(bag.missing ?? "none")
