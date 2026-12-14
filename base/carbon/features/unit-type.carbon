library "unit_type";

fn RecordPing() -> () {
  return ();
}

fn VerifyUnit() -> bool {
  let done: () = RecordPing();
  return done == ();
}
