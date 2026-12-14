open System
open System.Runtime.CompilerServices

type Node(name: string) =
    member _.Name = name

[<MethodImpl(MethodImplOptions.NoInlining)>]
let createWeakReference () =
    let strong = Node("cache")
    let weak = WeakReference<Node>(strong)
    let isAlive, target = weak.TryGetTarget()
    printfn "while alive: %b (%s)" isAlive (if isAlive then target.Name else "none")
    weak

let weakNode = createWeakReference ()
GC.Collect(GC.MaxGeneration, GCCollectionMode.Forced, true)
GC.WaitForPendingFinalizers()
GC.Collect(GC.MaxGeneration, GCCollectionMode.Forced, true)
let stillAlive, _ = weakNode.TryGetTarget()
printfn "after GC: %b" stillAlive
