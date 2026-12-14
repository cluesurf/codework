fn record-sign {|n log|
    if (> $n 0) {
        conj $log pos
    } elif (== $n 0) {
        conj $log zero
    } else {
        conj $log neg
    }
}

var log = []
set log = (record-sign 5 $log)
set log = (record-sign 0 $log)
set log = (record-sign -2 $log)
put $log
