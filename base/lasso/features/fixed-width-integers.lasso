<?lasso
local(small = bytes)
#small->import8bits(127)
local(port = bytes)
#port->import16bits(65535)
local(counter = bytes)
#counter->import64bits(1000000000000)
stdoutnl(array(#small->size, #port->size, #counter->size))
?>
