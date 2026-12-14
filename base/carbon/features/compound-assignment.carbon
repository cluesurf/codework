library "compound_assignment";

fn GetIndex(call_counter: i32*) -> i32 {
  *call_counter += 1;
  return 1;
}

fn BumpSlot(counts: array(i32, 2)*, call_counter: i32*) {
  (*counts)[GetIndex(call_counter)] += 5;
}

fn VerifyCompoundAssignment() -> (i32, i32, i32) {
  var counts: array(i32, 2) = (10, 20);
  var call_counter: i32 = 0;
  BumpSlot(&counts, &call_counter);
  return (counts[0], counts[1], call_counter);
}
