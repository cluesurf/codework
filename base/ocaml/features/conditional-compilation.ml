(* Preprocessed at compile time via cppo:
   cppo -D WIN32 conditional-compilation.ml (Windows) or cppo conditional-compilation.ml (Unix) *)
#ifdef WIN32
let platform_sep () = "\\"
#else
let platform_sep () = "/"
#endif

let () = print_endline (platform_sep ())
