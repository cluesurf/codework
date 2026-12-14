type string is int[]
type Named is {string name, ...}
type Aged is {int age, ...}
type NamedAndAged is Named & Aged

function badgeName(NamedAndAged person) -> (string):
    return person.name

function badgeAge(NamedAndAged person) -> (int):
    return person.age

public export method test():
    NamedAndAged ada = {name: "Ada", age: 36}
    assume badgeName(ada) == "Ada" && badgeAge(ada) == 36
