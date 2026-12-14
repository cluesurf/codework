REBOL [Title: "Map Literals"]

ports: make map! ["http" 80 "https" 443 "ssh" 22]
print select ports "https"
