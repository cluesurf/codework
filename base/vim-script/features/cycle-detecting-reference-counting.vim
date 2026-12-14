vim9script

class Node
    public var name: string
    public var next: Node = null_object
    def new(this.name)
    enddef
endclass

var a: Node = Node.new('a')
var b: Node = Node.new('b')
a.next = b
b.next = a
a = null_object
b = null_object
garbagecollect(1)  # cycle detector reclaims unreachable mutual cycle
