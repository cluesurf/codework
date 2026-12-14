effect Log where {
  log : (Text) -> Unit
}

applyTwice : forall a, e. ((a) ->{e} a, a) ->{e} a
applyTwice(f, x) = f(f(x))

pure-res = applyTwice(fn(n) -> n + 1, 1)
logged-res() = applyTwice(fn(n) -> {
  log(int.to-text(n))
  n + 1
}, 1)
