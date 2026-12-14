import java.lang.ref.WeakReference

class Node {
    String name
    Node next
}

def head = new Node(name: 'head', next: new Node(name: 'middle', next: new Node(name: 'tail')))
WeakReference<Node> orphanRef = {
    def orphanA = new Node(name: 'orphanA')
    def orphanB = new Node(name: 'orphanB', next: orphanA)
    orphanA.next = orphanB
    new WeakReference<>(orphanA)
}()

System.gc()
assert head.next.next.name == 'tail'
