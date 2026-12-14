function classify_sign --argument-names n
    if test $n -gt 0
        echo "positive"
    else if test $n -lt 0
        echo "negative"
    else
        echo "zero"
    end
end

classify_sign 7
classify_sign -3
classify_sign 0
