val port : int = 8080
val nextPort : int = port + 1

(* Standard ML val bindings are strictly immutable:
   attempting `port := 9090` is a compile-time type error because `port`
   has type `int` rather than `int ref`, and `=` is equality comparison. *)
val checked = (port = 8080) andalso (nextPort = 8081)
