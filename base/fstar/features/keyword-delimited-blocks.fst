module KeywordDelimitedBlocks

let classify_sign (n : int) : string =
  begin
    if n > 0 then begin
      "positive"
    end else if n < 0 then begin
      "negative"
    end else begin
      "zero"
    end
  end

let verify_sign () : Lemma
  (classify_sign 5 == "positive" /\
   classify_sign (-2) == "negative" /\
   classify_sign 0 == "zero") = ()
