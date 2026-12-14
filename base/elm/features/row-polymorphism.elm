module RowPolymorphism exposing (Named, adaResult, addBadge, linResult)


type alias Named r =
    { r | name : String, badge : String }


-- Elm extensible records preserve every unmentioned row field `r` across updates.
addBadge : Named r -> Named r
addBadge record =
    { record | badge = "vip" }


adaResult : { name : String, age : Int, badge : String }
adaResult =
    addBadge { name = "Ada", age = 36, badge = "standard" }


linResult : { name : String, badge : String }
linResult =
    addBadge { name = "Lin", badge = "standard" }
