structure SignClassifier =
struct
  fun classifySign (n : int) : string =
    let
      val result =
        if n > 0 then "positive"
        else if n < 0 then "negative"
        else "zero"
    in
      result
    end
end

val positive = SignClassifier.classifySign 5
val negative = SignClassifier.classifySign ~2
val zero = SignClassifier.classifySign 0
