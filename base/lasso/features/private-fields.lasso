<?lasso
define SecretCounter => type {
  data private count::integer = 0
  public next()::integer => {
    .count += 1
    return .count
  }
}

local(counter = SecretCounter)
stdoutnl(array(#counter->next, #counter->next))
// #counter->count fails outside SecretCounter because count is private
?>
