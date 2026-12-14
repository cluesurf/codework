<?lasso
local(ports = map('http' = 80, 'https' = 443, 'ssh' = 22))
stdoutnl(#ports->find('https'))
?>
