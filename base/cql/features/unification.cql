typeside TermTy = literal {
  types Term
  constants c3 c10 c20 : Term
  functions
    pair : Term, Term -> Term
    node : Term, Term -> Term
}

schema Vars = literal : TermTy {
  entities Env
  attributes x y z : Env -> Term
}

instance Unified = literal : Vars {
  generators e : Env
  equations pair(e.x, node(c3, e.y)) = pair(c10, node(e.z, c20))
}
