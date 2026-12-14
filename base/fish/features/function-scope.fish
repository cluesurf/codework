function pick_label --argument-names flag
    if test $flag = true
        set -f label "active"
    else
        set -f label "idle"
    end
    echo $label
end

pick_label true
