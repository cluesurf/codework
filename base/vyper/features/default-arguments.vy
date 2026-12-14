# pragma version ^0.4.0

@internal
@pure
def _greet(name: String[32], punctuation: String[4] = "!") -> String[48]:
    return concat("Hello, ", name, punctuation)

@external
@pure
def greet(name: String[32], punctuation: String[4] = "!") -> String[48]:
    return self._greet(name, punctuation)

@external
@pure
def check_greetings() -> (String[48], String[48]):
    return self._greet("Ada"), self._greet("Ada", "?")
