// Runtime is-guard narrows a base value type along the true branch
class Value:
    def kind() -> string:
        return "value"

class TextValue : Value:
    text: string

class NumberValue : Value:
    num: float

def text_length(v: Value) -> int:
    if v is TextValue:
        return v.text.length
    return 0

assert text_length(TextValue { "lobster" }) == 7
assert text_length(NumberValue { 3.5 }) == 0
