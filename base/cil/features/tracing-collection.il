.class public auto ansi Node extends [System.Runtime]System.Object
{
  .field public class Node next
}

.class public auto ansi sealed GcDemo extends [System.Runtime]System.Object
{
  .method public hidebysig static class Node RunGcPass() cil managed
  {
    .maxstack 2
    .locals init (class Node head, class Node middle, class Node tail, class Node orphanA, class Node orphanB)
    newobj instance void Node::.ctor()
    stloc.0
    newobj instance void Node::.ctor()
    stloc.1
    newobj instance void Node::.ctor()
    stloc.2
    ldloc.0
    ldloc.1
    stfld class Node Node::next
    ldloc.1
    ldloc.2
    stfld class Node Node::next
    newobj instance void Node::.ctor()
    stloc.3
    newobj instance void Node::.ctor()
    stloc.s 4
    ldloc.3
    ldloc.s 4
    stfld class Node Node::next
    ldloc.s 4
    ldloc.3
    stfld class Node Node::next
    ldnull
    stloc.3
    ldnull
    stloc.s 4
    call void [System.Runtime]System.GC::Collect()
    ldloc.0
    ret
  }
}
