<?lasso
define greet(name::string, punctuation::string = '!')::string => {
  return 'Hello, ' + #name + #punctuation
}

stdoutnl(greet('Ada'))
stdoutnl(greet('Ada', '?'))
?>
