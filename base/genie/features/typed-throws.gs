[indent=4]

exception PortError
    EMPTY
    OUT_OF_RANGE

def parse_port (text : string) : int raises PortError
    if text.length == 0
        raise new PortError.EMPTY ("port is empty")
    port : int = int.parse (text)
    if port < 1 or port > 65535
        raise new PortError.OUT_OF_RANGE ("port out of range")
    return port

init
    try
        print ("%d", parse_port (""))
    except err : PortError.EMPTY
        print ("empty: %s", err.message)
    except err : PortError.OUT_OF_RANGE
        print ("range: %s", err.message)
