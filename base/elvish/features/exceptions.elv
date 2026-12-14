fn parse-positive {|text|
    var n = (num $text)
    if (<= $n 0) {
        fail "expected positive number"
    }
    put $n
}

fn safe-parse {|text|
    try {
        parse-positive $text
    } catch _ {
        put 0
    }
}

put (safe-parse "-4") (safe-parse "12")
