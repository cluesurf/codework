class val Node is Equatable[Node]
  let label: String
  let values: Array[I64] val

  new val create(label': String, values': Array[I64] val) =>
    label = label'
    values = values'

  fun box eq(that: box->Node): Bool =>
    if (label != that.label) or (values.size() != that.values.size()) then
      return false
    end
    var index: USize = 0
    while index < values.size() do
      try
        if values(index)? != that.values(index)? then return false end
      else
        return false
      end
      index = index + 1
    end
    true

actor Main
  new create(env: Env) =>
    let left = Node("a", recover val [as I64: 1; 2] end)
    let right = Node("a", recover val [as I64: 1; 2] end)
    let other = Node("a", recover val [as I64: 1; 3] end)
    env.out.print((left == right).string()) // true
    env.out.print((left == other).string()) // false
