module PhantomParameters

type user_tag = | UserTag
type order_tag = | OrderTag

type tagged_id (tag : Type0) = {
  value : int;
}

let find_user (id : tagged_id user_tag) : string =
  "user#" ^ string_of_int id.value

let user_id : tagged_id user_tag = { value = 7 }
let order_id : tagged_id order_tag = { value = 7 }

let found_user : string = find_user user_id
// Calling `find_user order_id` is rejected at compile time.

let verify_phantom () : Lemma (found_user == "user#7") = ()
