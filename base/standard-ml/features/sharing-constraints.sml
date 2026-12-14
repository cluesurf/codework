signature NODE = sig
  type id
  val lookup : id -> string
end

signature EDGE = sig
  type t
  type node_id
  val source : t -> node_id
end

functor GraphOps (
  structure Node : NODE
  structure Edge : EDGE
  sharing type Node.id = Edge.node_id
) = struct
  fun sourceLabel edge = Node.lookup (Edge.source edge)
end

structure IntNode : NODE = struct
  type id = int
  fun lookup id = "node-" ^ Int.toString id
end

structure IntEdge : EDGE = struct
  type t = int * int
  type node_id = int
  fun source (src, _) = src
end

structure Ops = GraphOps (structure Node = IntNode structure Edge = IntEdge)

val () =
  print (Ops.sourceLabel (1, 2) ^ "\n")
