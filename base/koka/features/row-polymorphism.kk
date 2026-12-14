// Koka provides native row polymorphism for effects and open field constraints via implicits.
pub struct person
  name : string
  age : int

pub struct guest
  name : string

pub struct badged<r>
  record : r
  badge : string

pub fun add-badge(record : r, ?name : (r) -> string) : badged<r>
  val _ = name(record)
  Badged(record, "vip")

pub fun main()
  val ada = add-badge(Person("Ada", 36))
  val lin = add-badge(Guest("Lin"))
  println(ada.record.name ++ " (" ++ ada.record.age.show ++ ") [" ++ ada.badge ++ "]")
  println(lin.record.name ++ " [" ++ lin.badge ++ "]")
