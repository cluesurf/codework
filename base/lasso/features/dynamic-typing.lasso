<?lasso
local(slot = 10)
local(sum = #slot + 5)
#slot = 'ten'
local(len = #slot->size)
stdoutnl(array(#sum, #len))
?>
