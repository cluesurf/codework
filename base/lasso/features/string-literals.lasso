<?lasso
local(greeting = 'Hello, "world"\n')
local(endsWithLf = #greeting->endsWith('\n'))
stdoutnl(#greeting->size)
stdoutnl(#endsWithLf)
?>
