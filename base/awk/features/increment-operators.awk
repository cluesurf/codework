BEGIN {
  counter = 5
  before = counter++
  after = ++counter
  print before, after, counter
}
