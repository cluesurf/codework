[indent=4]
uses Gee

init
    var numbers = [1, 2, 3]
    var total = 0
    for var n in numbers
        total += n * 2
    print ("%d", total)
