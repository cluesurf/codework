[indent=4]

exception NumberError
    NON_POSITIVE

def parse_positive (text : string) : int raises NumberError
    value : int = int.parse (text)
    if value <= 0
        raise new NumberError.NON_POSITIVE ("expected positive integer")
    return value

def safe_parse (text : string) : int
    try
        return parse_positive (text)
    except err : NumberError
        return 0

init
    print ("%d %d", safe_parse ("-4"), safe_parse ("12"))
