module type NODE = sig
  type id

  val lookup : id -> string
end

module type EDGE = sig
  type t
  type node_id

  val source : t -> node_id
end

module Graph_ops (Node : NODE) (Edge : EDGE with type node_id = Node.id) = struct
  let source_label edge = Node.lookup (Edge.source edge)
end

module Int_node = struct
  type id = int

  let lookup id = Printf.sprintf "node-%d" id
end

module Int_edge = struct
  type t = int * int
  type node_id = int

  let source (src, _) = src
end

module Ops = Graph_ops (Int_node) (Int_edge)

let () =
  assert (Ops.source_label (1, 2) = "node-1");
  print_endline (Ops.source_label (1, 2))
