typeside Ty = literal { imports sql }

schema Graph = literal : Ty {
  entities Node Edge Path
  foreign_keys
    esrc edst : Edge -> Node
    psrc pdst : Path -> Node
}

constraints Reachable = literal : Graph {
  forall e:Edge -> exists p:Path where p.psrc = e.esrc p.pdst = e.edst
  forall p:Path e:Edge where p.pdst = e.esrc -> exists q:Path where q.psrc = p.psrc q.pdst = e.edst
}
