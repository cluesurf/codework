(* MLton monomorphizes functors and polymorphic functions across the whole
   program into unboxed Int32 and Real64 specializations. *)
signature ADDABLE = sig
  type t
  val add : t * t -> t
  val byteSize : int
end

functor PairAdder (A : ADDABLE) = struct
  fun addPair (left : A.t, right : A.t) : A.t = A.add (left, right)
  val elementBytes = A.byteSize
end

structure Int32Adder = PairAdder (struct
  type t = Int32.int
  val add = Int32.+
  val byteSize = Option.valOf Int32.precision div 8
end)

structure Real64Adder = PairAdder (struct
  type t = Real64.real
  val add = Real64.+
  val byteSize = 8
end)

val () =
  print (
    Int32.toString (Int32Adder.addPair (4, 7)) ^ " (" ^
    Int.toString Int32Adder.elementBytes ^ "B), " ^
    Real64.toString (Real64Adder.addPair (1.5, 3.0)) ^ " (" ^
    Int.toString Real64Adder.elementBytes ^ "B)\n"
  )
