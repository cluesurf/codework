module property_based_testing {
  pure def reverseList(xs: List[int]): List[int] =
    xs.foldl([], (acc, item) => [item].concat(acc))

  var sample: List[int]

  action init = { sample' = [] }

  action appendAny = {
    nondet v = 0.to(9).oneOf()
    sample' = sample.append(v)
  }

  // Checked over 100 generated traces with: quint run --max-samples=100 --invariant=reverseInvolutive
  val reverseInvolutive: bool = reverseList(reverseList(sample)) == sample

  run involutiveTest = {
    init.then(4.reps(_ => appendAny)).then(assert(reverseInvolutive))
  }
}
