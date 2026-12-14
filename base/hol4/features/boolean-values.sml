val isReady : bool = true
val hasError : bool = false

val readyAndClean : bool = isReady andalso not hasError
val blocked : bool = not isReady orelse hasError
val comparison : bool = false orelse (3 > 5)

(* bool is strictly distinct from int; using `1` in `if 1 then true else false` is rejected. *)
val checked = readyAndClean andalso not blocked andalso not comparison
