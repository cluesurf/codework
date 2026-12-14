fn add-one {|x| put (+ $x 1) }
fn square {|x| put (* $x $x) }

var ops = [$add-one~ $square~]
var value = 3
for op $ops {
    set value = ($op $value)
}
put $value
