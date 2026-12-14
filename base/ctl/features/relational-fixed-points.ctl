-- CTL reachability EF is a least fixed point: EF p = mu Z. (p || EX Z)
-- Transitive closure along edges 1 -> 2 -> 3 -> 4
AG (at_1 -> EF at_2)
AG (at_1 -> EF at_3)
AG (at_1 -> EF at_4)
AG (valid_node)
