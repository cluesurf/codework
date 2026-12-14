struct Email(Copyable, Movable):
    var raw: String

    @implicit
    fn __init__(out self, value: StringLiteral):
        self.raw = String(value)


fn main():
    var contact: Email = "ada@example.org"
    print(contact.raw)
