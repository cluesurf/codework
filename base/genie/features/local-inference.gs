[indent=4]
uses Gee

def summarize () : int
    var count = 42
    var scores = [1.5, 2.5]
    return count + scores.size

init
    print ("%d", summarize ())
