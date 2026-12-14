let var total = 0;

for value in 2..=10 {
  if value % 2 == 0 {
    total = total + value;
  }
}

assert(total == 30);
