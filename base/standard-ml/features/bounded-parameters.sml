signature ORDERED = sig
  type t
  val compare : t * t -> order
end

functor OrderOps (Ord : ORDERED) = struct
  fun largest (first : Ord.t, second : Ord.t) : Ord.t =
    case Ord.compare (first, second) of
      LESS => second
    | _ => first
end

structure IntOrd = OrderOps (struct type t = int val compare = Int.compare end)
structure StrOrd = OrderOps (struct type t = string val compare = String.compare end)

val () =
  print (
    Int.toString (IntOrd.largest (7, 12)) ^ ", " ^
    StrOrd.largest ("apple", "pear") ^ "\n"
  )
