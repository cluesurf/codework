(* Functor constraint `with type node_id = Node.id` unifies abstract module types. *)
module type NODE = sig
  type id
  val lookup : id -> string
end;;

module type EDGE = sig
  type t
  type node_id
  val source : t -> node_id
end;;

module GraphOps (Node : NODE) (Edge : EDGE with type node_id = Node.id) = struct
  let source_label edge = Node.lookup (Edge.source edge)
end;;

module IntNode = struct
  type id = int
  let lookup id = Printf.sprintf "node-%d" id
end;;

module IntEdge = struct
  type t = int * int
  type node_id = int
  let source (src, _) = src
end;;

module Ops = GraphOps (IntNode) (IntEdge);;

let () =
  assert (Ops.source_label (7, 9) = "node-7");;
