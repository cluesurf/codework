<?lasso
// $ marks thread/page variables, # marks local variables
var(count = 2)
local(scores = array(10, 20))
local(meta = map('active' = 1))
local(total = $count + #scores->size)
stdoutnl(#total)
?>
