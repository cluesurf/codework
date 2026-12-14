datatype user_tag = UserTag
datatype order_tag = OrderTag

signature TAGGED_ID = sig
  type 'tag t
  val makeUser : int -> user_tag t
  val makeOrder : int -> order_tag t
  val toInt : 'tag t -> int
end

structure TaggedId :> TAGGED_ID = struct
  type 'tag t = int
  fun makeUser n = n
  fun makeOrder n = n
  fun toInt n = n
end

fun findUser (id : user_tag TaggedId.t) =
  "user#" ^ Int.toString (TaggedId.toInt id)

val label = findUser (TaggedId.makeUser 7)

(* findUser (TaggedId.makeOrder 7) fails at compile time. *)
val () =
  print (label ^ "\n")
