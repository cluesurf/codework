(* Poly/ML provides native POSIX OS threads in the Thread library. *)
fun spawnWorker work =
  let
    val mutex = Thread.Mutex.mutex ()
    val doneVar = Thread.ConditionVar.conditionVar ()
    val finished = ref false
    val _ =
      Thread.Thread.fork (fn () =>
        (work ();
         Thread.Mutex.lock mutex;
         finished := true;
         Thread.ConditionVar.signal doneVar;
         Thread.Mutex.unlock mutex), [])
    fun join () =
      (Thread.Mutex.lock mutex;
       while not (!finished) do Thread.ConditionVar.wait (doneVar, mutex);
       Thread.Mutex.unlock mutex)
  in
    join
  end

fun threadedSum (leftValues, rightValues) =
  let
    val leftSlot = ref 0
    val rightSlot = ref 0
    val sum = List.foldl (op +) 0
    val joinLeft = spawnWorker (fn () => leftSlot := sum leftValues)
    val joinRight = spawnWorker (fn () => rightSlot := sum rightValues)
  in
    joinLeft ();
    joinRight ();
    !leftSlot + !rightSlot
  end

val () =
  print (Int.toString (threadedSum ([1, 2, 3], [4, 5, 6])) ^ "\n")
