module demo.Threads

import java.lang.Thread
import java.lang.Runnable

function main = |args| {
  let slots = array[0, 0]
  let t1 = Thread(asInterfaceInstance(Runnable.class, || { slots: set(0, 1 + 2 + 3) }))
  let t2 = Thread(asInterfaceInstance(Runnable.class, || { slots: set(1, 4 + 5 + 6) }))
  t1: start()
  t2: start()
  t1: join()
  t2: join()
  println(slots: get(0) + slots: get(1))
}
