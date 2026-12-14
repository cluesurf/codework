[indent=4]

exception PortError
    INVALID

def read_port (text : string) : int raises PortError
    port : int = int.parse (text)
    if port <= 0 or port > 65535
        raise new PortError.INVALID ("invalid port: %s", text)
    return port

init
    try
        print ("%d", read_port ("8080"))
    except err : PortError
        print ("error: %s", err.message)
