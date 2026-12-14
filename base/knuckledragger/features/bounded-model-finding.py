import kdrag.smt as smt

Node, nodes = smt.EnumSort("Node", ["n0", "n1", "n2", "n3"])
edge = smt.Function("next", Node, Node, smt.BoolSort())
reach = smt.TransitiveClosure(edge)

solver = smt.Solver()
n = smt.Const("n", Node)
solver.add(smt.Exists([n], reach(n, n)))

assert solver.check() == smt.sat
counterexample = solver.model()
