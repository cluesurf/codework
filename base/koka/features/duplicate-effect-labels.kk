effect state<a>
  fun get() : a
  fun put(value : a) : ()

fun run-state(init : a, action : () -> <state<a>|e> b) : e (b, a)
  var current := init
  with handler
    return(result) (result, current)
    fun get() current
    fun put(value) current := value
  action()

pub fun run-nested-counters() : (int, int)
  val ((inner-val, _), outer-val) =
    run-state(10) fn()
      run-state(0) fn()
        put(get() + 1)
        put(get() + 1)
        val outer = mask<state<int>> { get() }
        (get(), outer)
  (inner-val, outer-val)

pub fun main()
  val (inner, outer) = run-nested-counters()
  println("inner=" ++ inner.show ++ ", outer=" ++ outer.show)
