<?lasso
define display_name(nickname)::string => {
  return #nickname == null ? 'guest' | #nickname->asString
}

local(nickname = null)
stdoutnl(display_name(#nickname))
stdoutnl(display_name(''))
?>
