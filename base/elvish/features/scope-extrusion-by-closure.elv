fn make-adder {|offset|
    put {|value| put (+ $value $offset) }
}

var add-ten = (make-adder 10)
put ($add-ten 7)
