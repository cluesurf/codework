module type NODE = {
  type id
  val lookup : id -> i64
}

module type EDGE = {
  type edge
  type node_id
  val source : edge -> node_id
}

module graph_ops (Node: NODE) (Edge: EDGE with node_id = Node.id) = {
  def source_value (e: Edge.edge) : i64 =
    Node.lookup (Edge.source e)
}

module int_node = {
  type id = i64
  def lookup (k: id) : i64 = k * 10
}

module int_edge = {
  type edge = (i64, i64)
  type node_id = i64
  def source ((src, _): edge) : node_id = src
}

module ops = graph_ops int_node int_edge

entry main : i64 =
  ops.source_value (3, 7)
