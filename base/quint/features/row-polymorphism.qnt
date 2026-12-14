module row_polymorphism {
  // Row variable r preserves unmentioned fields such as age across updates.
  pure def promoteBadge(rec: { name: str, badge: str | r }): { name: str, badge: str | r } =
    { ...rec, badge: "vip" }

  pure val ada = promoteBadge({ name: "Ada", age: 36, badge: "member" })
  pure val lin = promoteBadge({ name: "Lin", badge: "member" })

  run rowPolymorphismTest = {
    assert(ada.age == 36 and ada.badge == "vip" and lin.name == "Lin" and lin.badge == "vip")
  }
}
