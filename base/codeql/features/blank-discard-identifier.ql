predicate pair(int first, string second) {
  first = 1 and second = "Ada"
}

string secondValue() {
  pair(_, result)
}

select secondValue()
