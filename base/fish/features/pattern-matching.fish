function classify_score --argument-names score
    switch $score
        case 100
            echo "perfect"
        case '8[0-9]' '9[0-9]'
            echo "strong"
        case '6[0-9]' '7[0-9]'
            echo "passing"
        case '*'
            echo "retry"
    end
end

for s in 100 88 65 42
    classify_score $s
end
