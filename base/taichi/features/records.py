from dataclasses import dataclass
import taichi as ti

ti.init(arch=ti.cpu)

@dataclass(frozen=True)
class Book:
    title: str
    pages: int

book = Book(title="SICP", pages=657)
summary = f"{book.title} ({book.pages} pages)"
print(summary)
