class Printable:
    def print_label(self) -> str:
        return "label"


class Serializable:
    def to_bytes(self) -> list[int]:
        return [1, 2]


class Document(Printable, Serializable):
    """Combines printable and serializable behavior."""


doc = Document()
print(doc.print_label(), doc.to_bytes())
