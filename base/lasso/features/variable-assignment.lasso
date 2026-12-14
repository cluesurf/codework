<?lasso
define finalScore()::integer => {
  local(score = 10)
  #score = #score + 15
  #score = 40
  return #score
}

stdoutnl(finalScore())
?>
