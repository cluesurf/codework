typeside Ty = literal { imports sql }

schema Order = literal : Ty {
  entities Node Leq
  foreign_keys lhs rhs : Leq -> Node
}

constraints TransitiveLeq = literal : Order {
  forall x y:Leq where x.rhs = y.lhs -> exists z:Leq where z.lhs = x.lhs z.rhs = y.rhs
}

instance Base = literal : Order {
  generators a b c : Node ab bc : Leq
  equations ab.lhs = a ab.rhs = b bc.lhs = b bc.rhs = c
}

instance Propagated = chase TransitiveLeq Base
