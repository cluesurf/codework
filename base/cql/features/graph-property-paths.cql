typeside Ty = literal { imports sql }

schema OrgGraph = literal : Ty {
  entities Person Edge Reach
  foreign_keys
    src dst : Edge -> Person
    rsrc rdst : Reach -> Person
  attributes pname : Person -> Varchar
}

constraints ManagesPlus = literal : OrgGraph {
  forall e:Edge -> exists r:Reach where r.rsrc = e.src r.rdst = e.dst
  forall r:Reach e:Edge where r.rdst = e.src -> exists r2:Reach where r2.rsrc = r.rsrc r2.rdst = e.dst
}
