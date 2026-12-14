<?lasso
local(words = array('ant', 'bear', 'cat'))
local(total = 0)
with word in #words do => {
  #total += #word->size
}
stdoutnl(#total)
?>
