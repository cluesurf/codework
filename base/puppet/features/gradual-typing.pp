function load_raw($flag) {
  if $flag { 21 } else { 'bad' }
}

function double_count(Integer $n) >> Integer {
  $n * 2
}

# Runtime type contract accepts 21 and raises a TypeMismatch error on 'bad'
$doubled = double_count(load_raw(true))
