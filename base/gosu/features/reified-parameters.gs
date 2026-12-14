uses java.util.ArrayList

reified function filterByType<T>(items : List<Object>) : List<T> {
  var matches = new ArrayList<T>()
  for (item in items) {
    if (item typeis T) {
      matches.add(item)
    }
  }
  return matches
}

var mixed : List<Object> = {1, "red", 2, "blue"}
print(filterByType<String>(mixed))
print(filterByType<Integer>(mixed))
