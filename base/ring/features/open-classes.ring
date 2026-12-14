class IntValue
    value = 0
    func init(v)
        value = v

class EvenExtension
    func isEvenNumber()
        return value % 2 = 0

mergemethods(:IntValue, :EvenExtension)
see (new IntValue(4)).isEvenNumber() + nl
see (new IntValue(7)).isEvenNumber() + nl
