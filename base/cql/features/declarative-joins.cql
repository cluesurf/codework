typeside Ty = literal { imports sql }

schema HR = literal : Ty {
  entities Person Department
  foreign_keys dept : Person -> Department
  attributes pname : Person -> Varchar dname : Department -> Varchar
}

schema Joined = literal : Ty {
  entities Pair
  attributes pname : Pair -> Varchar dname : Pair -> Varchar
}

query PersonDept = literal : HR -> Joined {
  entity Pair -> {
    from p:Person d:Department
    where p.dept = d
    attributes pname -> p.pname dname -> d.dname
  }
}
