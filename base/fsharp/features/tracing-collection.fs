open System
open System.Runtime.CompilerServices

type Node(value: string) =
    member _.Value = value
    member val Next: Node option = None with get, set

[<MethodImpl(MethodImplOptions.NoInlining)>]
let createOrphanCycle () =
    let orphanA = Node("orphanA")
    let orphanB = Node("orphanB")
    orphanA.Next <- Some orphanB
    orphanB.Next <- Some orphanA
    (WeakReference<Node>(orphanA), WeakReference<Node>(orphanB))

let tail = Node("tail")
let middle = Node("middle", Next = Some tail)
let head = Node("head", Next = Some middle)
let weakA, weakB = createOrphanCycle ()

GC.Collect(GC.MaxGeneration, GCCollectionMode.Forced, true)
GC.WaitForPendingFinalizers()
GC.Collect(GC.MaxGeneration, GCCollectionMode.Forced, true)

let aliveA, _ = weakA.TryGetTarget()
let aliveB, _ = weakB.TryGetTarget()
printfn "tail=%s orphanAlive=(%b,%b)" head.Next.Value.Next.Value.Value aliveA aliveB
