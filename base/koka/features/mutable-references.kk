pub fun add-five(cell : ref<h, int>) : <read<h>,write<h>> ()
  cell := !cell + 5

pub fun main()
  val total = ref(10)
  add-five(total)
  println(!total)
