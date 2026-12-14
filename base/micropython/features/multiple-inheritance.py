class Printable:
    def print_label(self):
        return "label"


class Serializable:
    def to_bytes(self):
        return [1, 2]


class Document(Printable, Serializable):
    """Combines Printable and Serializable behavior."""


doc = Document()
print(doc.print_label())
print(doc.to_bytes())
