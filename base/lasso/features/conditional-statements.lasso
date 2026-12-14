<?lasso
define record_sign(n::integer, log::array) => {
  if(#n > 0) => {
    #log->insert('pos')
  } else if(#n == 0) => {
    #log->insert('zero')
  } else => {
    #log->insert('neg')
  }
}

local(entries = array)
record_sign(-4, #entries)
stdoutnl(#entries->first)
?>
