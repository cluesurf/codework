fun tags: set String {
  "red" + "blue" + "red" + "green"
}

assert deduplicatedSize {
  #tags = 3
}

check deduplicatedSize for 4
