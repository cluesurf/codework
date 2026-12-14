# BitBake shell tasks use curly braces for function and compound scopes
clamp() {
    value=$1
    low=$2
    high=$3
    if [ "$value" -lt "$low" ]; then
        {
            echo "$low"
            return 0
        }
    fi
    if [ "$value" -gt "$high" ]; then
        {
            echo "$high"
            return 0
        }
    fi
    {
        echo "$value"
    }
}

do_clamp_demo() {
    test "$(clamp 15 0 10)" = "10"
    test "$(clamp -3 0 10)" = "0"
    test "$(clamp 7 0 10)" = "7"
}
addtask clamp_demo
