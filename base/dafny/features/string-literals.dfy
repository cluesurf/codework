method Main() {
  var greeting: string := "Hello, \"world\"\n";
  assert |greeting| == 15;
  assert greeting[7] == '"';
  assert greeting[14] == '\n';
  print greeting;
}
