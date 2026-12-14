enum Status {
  Ready
  Pending
}

enum JobState {
  Ready
  Idle
}

fn describe(status : Status) -> String {
  match status {
    Ready => "ready"
    Pending => "pending"
  }
}

fn main {
  let _job : JobState = Ready
  // Expected parameter type Status resolves Ready without repeating Status::
  println(describe(Ready))
}
