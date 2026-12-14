fn make-adder {|step|
    put {|x| put (+ $x $step) }
}

var add-five = (make-adder 5)
put ($add-five 7)
