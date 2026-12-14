# BitBake shell tasks delimit conditionals with if/then/elif/else/fi keywords
classifySign() {
    n=$1
    if [ "$n" -gt 0 ]; then
        echo "positive"
    elif [ "$n" -lt 0 ]; then
        echo "negative"
    else
        echo "zero"
    fi
}

do_classify_demo() {
    test "$(classifySign 5)" = "positive"
    test "$(classifySign -2)" = "negative"
    test "$(classifySign 0)" = "zero"
}
addtask classify_demo
