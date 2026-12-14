addBadge : forall r. ({ name : Text | r }) ->{} { name : Text, badge : Text | r }
addBadge(record) = { record with badge = "vip" }

updated = addBadge({ name = "Ada", age = 36 })
