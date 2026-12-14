ports:("http";"https";"ssh")!80 443 22
lookupPort:{[name] ports[name]}

lookupPort "https"   / 443
lookupPort "ssh"     / 22
