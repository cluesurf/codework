<?lasso
define parsePositive(text::string)::integer => {
  local(n = integer(#text))
  fail_if(#n <= 0, -1, 'value must be positive')
  return #n
}

define safeParse(text::string)::integer => {
  protect => {
    handle_error => { return 0 }
    return parsePositive(#text)
  }
}

stdoutnl(array(safeParse('-4'), safeParse('12')))
?>
