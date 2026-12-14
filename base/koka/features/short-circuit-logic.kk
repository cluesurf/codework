pub fun safe-divides(divisor : int, dividend : int) : bool
  divisor != 0 && (dividend % divisor == 0)

pub fun main()
  var probe-count := 0
  fun probe-side-effect()
    probe-count := probe-count + 1
    True
  val div-result = safe-divides(0, 10)
  val or-result = True || probe-side-effect()
  println(div-result.show ++ ", " ++ or-result.show ++ ", probes=" ++ probe-count.show)
