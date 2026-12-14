var files = [
    [&name=a.txt &size=120]
    [&name=b.txt &size=500]
]

var large = [(
    all $files | each {|row|
        if (> $row[size] 200) {
            put $row[name]
        }
    }
)]
put $large
