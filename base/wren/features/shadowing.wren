var value = "42"
{
  var parsed = Num.fromString(value)
  var value = parsed
  {
    var doubled = value * 2
    var value = doubled
    System.print(value)
  }
}
