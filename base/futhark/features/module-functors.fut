module type STEP = {
  val delta : i64
}

module make_counter (Step: STEP) = {
  def increment (x: i64) : i64 =
    x + Step.delta
}

module step_five : STEP = {
  def delta : i64 = 5
}

module counter_by_five = make_counter step_five

entry main : i64 =
  counter_by_five.increment 10
