// `run` introduces a rank-2 heap token `h` and erases `st<h>`, keeping `sum-mutably` total.
pub fun sum-mutably(items : list<int>) : total int
  run fn()
    val total = ref(0)
    items.foreach fn(n)
      total := !total + n
    !total

// Returning `ref<h, int>` from `run` is rejected at compile time (rank-2 escape error).
pub fun main()
  println(sum-mutably([2, 4, 6]))
