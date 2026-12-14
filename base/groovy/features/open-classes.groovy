Integer.metaClass.isEvenNumber = { -> (delegate as int) % 2 == 0 }

assert 4.isEvenNumber()
assert !7.isEvenNumber()
println([4.isEvenNumber(), 7.isEvenNumber()])
