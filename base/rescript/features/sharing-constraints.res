module type NodeSig = {
  type id
  let lookup: id => string
}

module type EdgeSig = {
  type t
  type nodeId
  let source: t => nodeId
}

module GraphOps = (Node: NodeSig, Edge: EdgeSig with type nodeId = Node.id) => {
  let sourceLabel = (edge: Edge.t): string => Node.lookup(Edge.source(edge))
}

module IntNode = {
  type id = int
  let lookup = id => `node-${Int.toString(id)}`
}

module IntEdge = {
  type t = (int, int)
  type nodeId = int
  let source = ((src, _)) => src
}

module Ops = GraphOps(IntNode, IntEdge)
assert(Ops.sourceLabel((1, 2)) == "node-1")
Console.log(Ops.sourceLabel((1, 2)))
