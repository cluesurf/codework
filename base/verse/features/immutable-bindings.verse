ReadImmutablePort() : int =
    Port : int = 8080
    NextPort : int = Port + 1
    # Reassigning Port is rejected at compile time because Port is not var:
    # set Port = 9090
    NextPort
