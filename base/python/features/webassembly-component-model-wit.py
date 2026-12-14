# WIT interface (greeter.wit):
# package demo:greeter;
# interface greeter {
#     record person { name: string, age: u32 }
#     greet: func(p: person) -> string;
# }
# Build component: componentize-py -d greeter.wit -w app componentize app -o greeter.wasm
from dataclasses import dataclass


@dataclass(frozen=True)
class Person:
    name: str
    age: int


class Greeter:
    def greet(self, person: Person) -> str:
        return f"Hello, {person.name} ({person.age})"


print(Greeter().greet(Person("Ada", 36)))
