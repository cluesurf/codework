import std/[macros, strutils]

macro makeGetters(typeBlock: untyped): untyped =
  result = newStmtList(typeBlock)
  let def = typeBlock[0][0]
  let typeName = def[0]
  let recList = def[2][2]
  for identDefs in recList:
    let fieldType = identDefs[^2]
    for i in 0 ..< identDefs.len - 2:
      let field = identDefs[i]
      let getter = ident("get" & capitalizeAscii($field))
      result.add quote do:
        proc `getter`(self: `typeName`): `fieldType` =
          self.`field`

makeGetters:
  type Point = object
    x: int
    y: int

let point = Point(x: 3, y: 8)
echo point.getX(), " ", point.getY()
