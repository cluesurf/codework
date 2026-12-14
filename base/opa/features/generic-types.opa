function 'a firstOrDefault(list('a) items, 'a fallback) {
  match (items) {
    case [head | _]: head
    case []: fallback
  }
}

firstNumber = firstOrDefault([10, 20], 0);
firstText = firstOrDefault([], "none");

println("{firstNumber}, {firstText}");
