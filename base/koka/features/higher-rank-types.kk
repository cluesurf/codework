pub fun apply-to-both(
  transform : forall<a> (list<a>) -> int,
  numbers : list<int>,
  words : list<string>
) : (int, int)
  (transform(numbers), transform(words))

pub fun main()
  val (num-count, word-count) = apply-to-both(list/length, [1, 2, 3], ["a", "b"])
  println(num-count.show ++ ", " ++ word-count.show)
