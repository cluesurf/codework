fn connect {|&host=localhost &port=80 &tls=$false|
    var scheme = (if $tls { put https } else { put http })
    put $scheme"://"$host":"$port
}

put (connect &tls=$true &port=443 &host=example.com)
