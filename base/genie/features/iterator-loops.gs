[indent=4]
uses Gee

init
    words : list of string = ["ant", "bear", "cat"]
    total_length : int = 0
    for word in words
        total_length += word.length
    print ("%d", total_length)
