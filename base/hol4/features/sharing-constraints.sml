signature NODE = sig type id val lookup : id -> string end
signature EDGE = sig type node_id type t val source : t -> node_id end

functor GraphOps (
  structure Node : NODE
  structure Edge : EDGE
  sharing type Node.id = Edge.node_id
) =
struct
  fun sourceLabel (edge : Edge.t) : string =
    Node.lookup (Edge.source edge)
end

structure IntNode = struct
  type id = int
  fun lookup n = "node#" ^ Int.toString n
end

structure IntEdge = struct
  type node_id = int
  type t = int * int
  fun source (src, _) = src
end

structure IntGraph = GraphOps (structure Node = IntNode structure Edge = IntEdge)
val label = IntGraph.sourceLabel (4, 9)
