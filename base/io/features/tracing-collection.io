ChainNode := Object clone do(
    value ::= nil
    next ::= nil
    with := method(nodeValue, nextNode, self clone setValue(nodeValue) setNext(nextNode))
)

tail := ChainNode with("tail", nil)
middle := ChainNode with("middle", tail)
head := ChainNode with("head", middle)

orphanA := ChainNode with("a", nil)
orphanB := ChainNode with("b", orphanA)
orphanA setNext(orphanB)

weakA := WeakLink clone setLink(orphanA)
weakB := WeakLink clone setLink(orphanB)

orphanA = nil
orphanB = nil
Collector collect

head next next value println // tail
weakA link println           // nil
weakB link println           // nil
