function RecordPing(): ()
{
  ()
}

predicate VerifyUnit()
{
  var done: () := RecordPing();
  done == ()
}

method Main() {
  assert VerifyUnit();
  print VerifyUnit(), "\n";
}
