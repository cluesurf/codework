datatype user_tag = UserTag
datatype order_tag = OrderTag

datatype 'tag tagged_id = TaggedId of int

fun findUser (TaggedId value : user_tag tagged_id) : string =
  "user#" ^ Int.toString value

val userId : user_tag tagged_id = TaggedId 7
val orderId : order_tag tagged_id = TaggedId 7
val found = findUser userId

(* findUser orderId fails to compile because order_tag <> user_tag. *)
val checked = (found = "user#7")
