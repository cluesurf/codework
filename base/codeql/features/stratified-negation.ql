predicate employee(string name) {
  name = "Ada" or name = "Ben" or name = "Cam"
}

predicate manager(string name) {
  name = "Ada"
}

predicate nonManager(string x) {
  employee(x) and not manager(x)
}

from string x
where nonManager(x)
select x order by x
