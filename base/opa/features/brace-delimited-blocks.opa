function clamp(value, low, high) {
  if (value < low) {
    low
  } else {
    if (value > high) {
      high
    } else {
      value
    }
  }
}

println("{clamp(15, 0, 10)}");
println("{clamp(-3, 0, 10)}");
println("{clamp(7, 0, 10)}");
