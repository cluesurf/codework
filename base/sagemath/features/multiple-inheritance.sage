class Printable:
    def print_label(self):
        return "label"


class Serializable:
    def to_bytes(self):
        return [1, 2]


class Document(Printable, Serializable):
    pass


document = Document()
assert document.print_label() == "label"
assert document.to_bytes() == [1, 2]
print(document.print_label(), document.to_bytes())
