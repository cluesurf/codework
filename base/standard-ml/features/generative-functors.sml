signature ID = sig
  type t
  val make : int -> t
  val show : t -> string
end

functor NewId () :> ID = struct
  type t = int
  fun make n = n
  fun show n = Int.toString n
end

structure UserId = NewId ()
structure OrderId = NewId ()

val shown = UserId.show (UserId.make 1)

(* OrderId.show (UserId.make 1) fails: each NewId () generates a distinct type. *)
val () =
  print (shown ^ "\n")
