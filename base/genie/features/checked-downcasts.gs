[indent=4]

class TextValue : Object
    prop readonly text : string
    construct (value : string)
        _text = value

def string_length_or_minus_one (value : Object) : int
    var boxed = value as TextValue
    if boxed != null
        return boxed.text.length
    return -1

init
    print ("%d %d", string_length_or_minus_one (new TextValue ("genie")), string_length_or_minus_one (new Object ()))
