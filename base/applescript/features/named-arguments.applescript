on connect given host:hostName, port:portNumber, tls:useTls
    if useTls then
        set protocol to "https"
    else
        set protocol to "http"
    end if
    return protocol & "://" & hostName & ":" & (portNumber as text)
end connect

return connect given tls:true, port:443, host:"example.com"
