function display_name(Optional[String] $nickname) >> String {
  if $nickname == undef {
    'guest'
  } else {
    $nickname
  }
}

$nickname = undef
$label = display_name($nickname)
