# cython: language_level=3

class Printable:
    def print_label(self):
        return "label"


class Serializable:
    def to_bytes(self):
        return [1, 2]


class Document(Printable, Serializable):
    """Combines printable and serializable base classes."""


document = Document()
print(document.print_label())
print(document.to_bytes())
