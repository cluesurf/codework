structure Stats =
struct
  fun min (a : int, b : int) = if a < b then a else b
  fun max (a : int, b : int) = if a > b then a else b
  fun abs (x : int) = if x < 0 then ~x else x
end

val min = Stats.min
val max = Stats.max

val lowest = min (3, 7)
val highest = max (3, 7)
(* abs is not bound in this scope because only min and max were imported. *)
val checked = (lowest = 3) andalso (highest = 7)
