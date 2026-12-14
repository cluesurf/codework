class Node
    label = ""
    next = NULL
    func init(name)
        label = name

head = new Node("head")
head.next = new Node("middle")
head.next.next = new Node("tail")

orphanA = new Node("a")
orphanB = new Node("b")
orphanA.next = orphanB
orphanB.next = orphanA
orphanA = NULL
orphanB = NULL
callgc()
see head.next.next.label + nl
