(*
 * Literate Maple source interleaves block-comment prose with executable code.
 * The procedure below formats a greeting for any caller-supplied name.
 *)
Greet := proc(name::string)
    return cat("Hello, ", name, "!");
end proc:

(* Evaluate the greeting procedure on "Ada" and emit the result. *)
print(Greet("Ada")); # "Hello, Ada!"
