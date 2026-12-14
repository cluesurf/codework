structure Math = struct
  fun square x = x * x

  structure Test = struct
    fun run () =
      if square 5 = 25 andalso square ~3 = 9 then "ok"
      else raise Fail "Math.Test failed"
  end
end

val () =
  print (
    Int.toString (Math.square 5) ^ ", " ^
    Math.Test.run () ^ "\n"
  )
