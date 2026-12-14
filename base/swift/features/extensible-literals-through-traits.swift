struct Email: ExpressibleByStringLiteral {
    let raw: String

    init(stringLiteral value: String) {
        self.raw = value
    }
}

let contact: Email = "ada@example.org"
print(contact.raw, type(of: contact))
