function classify_sign(integer n)
    if n > 0 then
        return "positive"
    elsif n < 0 then
        return "negative"
    else
        return "zero"
    end if
end function

puts(1, classify_sign(7) & "\n")
puts(1, classify_sign(-3) & "\n")
puts(1, classify_sign(0) & "\n")
