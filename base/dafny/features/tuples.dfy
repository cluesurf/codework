method Main() {
  var person: (string, int) := ("Ada", 1843);
  var name := person.0;
  var year := person.1;
  assert name == "Ada" && year == 1843;
  print name, ", ", year, "\n";
}
