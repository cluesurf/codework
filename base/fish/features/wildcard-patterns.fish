function middle --argument-names triple
    switch $triple
        case '*:*:*'
            echo $triple | read -l -d ":" _ y _
            echo $y
        case '*'
            echo ""
    end
end

middle "first:center:last"
