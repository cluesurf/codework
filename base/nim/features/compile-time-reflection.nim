type
  User = object
    id: int
    name: string

proc fieldNames(T: typedesc): seq[string] =
  var sample: T
  for name, _ in fieldPairs(sample):
    result.add(name)

const userFields = fieldNames(User)
echo userFields
echo userFields.len
