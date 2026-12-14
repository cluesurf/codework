typeside Ty = literal { imports sql }

schema Org = literal : Ty {
  entities Employee
  attributes ename : Employee -> Varchar dept : Employee -> Varchar salary : Employee -> Integer
}

schema Out = literal : Ty {
  entities Result
  attributes ename : Result -> Varchar
}

query EngNames = literal : Org -> Out {
  entity Result -> {
    from e:Employee
    where e.dept = "Eng"
    attributes ename -> e.ename
  }
}
