# Transpile .sage source into readable Python (.sage.py):
#   sage --preparse source-to-source-transpilation.sage
#   python3 source-to-source-transpilation.sage.py
from sage.repl.preparse import preparse


def greet(name: str) -> str:
    return f"Hello, {name}!"


source = 'def greet(name: str) -> str:\n    return f"Hello, {name}!"\n'
emitted_python = preparse(source)
namespace = {}
exec(emitted_python, globals(), namespace)

message = namespace["greet"]("Ada")
assert message == "Hello, Ada!"
print(message)
