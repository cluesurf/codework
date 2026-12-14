signature AUTH = sig
  type token
  val issueToken : string -> token
  val tokenPrefix : token -> string
end

structure Auth :> AUTH = struct
  type token = string
  fun issueToken raw = raw
  fun tokenPrefix t = String.substring (t, 0, Int.min (3, String.size t))
end

val prefix = Auth.tokenPrefix (Auth.issueToken "abc123")

(* Auth.tokenPrefix "abc123" fails: token is opaque outside Auth. *)
val () =
  print (prefix ^ "\n")
