module demo.OpenClasses

augment java.lang.Integer {
  function isEvenNumber = |this| -> this % 2 == 0
}

function main = |args| {
  println([4: isEvenNumber(), 7: isEvenNumber()])
}
