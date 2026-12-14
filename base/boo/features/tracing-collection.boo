import System

class Node:
    public Value as string
    public Next as Node

    def constructor(value as string):
        Value = value

def createOrphanCycle() as WeakReference:
    orphanA = Node("a")
    orphanB = Node("b")
    orphanA.Next = orphanB
    orphanB.Next = orphanA
    return WeakReference(orphanA)

head = Node("head")
head.Next = Node("middle")
head.Next.Next = Node("tail")

weakOrphan = createOrphanCycle()
GC.Collect()
GC.WaitForPendingFinalizers()
GC.Collect()

print("tail=$(head.Next.Next.Value), orphanAlive=$(weakOrphan.IsAlive)")
