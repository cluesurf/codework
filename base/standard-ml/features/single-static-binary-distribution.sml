(* Link a single static native binary with MLton on musl Linux:
     mlton -link-opt -static -output hello single-static-binary-distribution.sml
   Verify zero shared-library dependencies with `ldd ./hello` and run `./hello`. *)
val greeting = "Hello, Ada!"

val () =
  print (greeting ^ "\n")
