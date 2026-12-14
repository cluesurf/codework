local applyTwice(operation, value) =
  operation(operation(value));

{
  applyTwice:: applyTwice,
  addedTwice: applyTwice(function(x) x + 3, 4),     // 10
  doubledTwice: applyTwice(function(x) x * 2, 3),   // 12
}
