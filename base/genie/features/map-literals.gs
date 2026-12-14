[indent=4]
uses Gee

init
    ports : dict of string, int = { "http": 80, "https": 443, "ssh": 22 }
    print ("%d", ports["https"])
