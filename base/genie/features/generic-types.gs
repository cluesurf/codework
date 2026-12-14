[indent=4]

def first_or_default of T (items : array of T, fallback : T) : T
    if items.length == 0
        return fallback
    return items[0]

init
    number : int = first_or_default of int ({10, 20}, 0)
    label : string = first_or_default of string ({}, "none")
    print ("%d %s", number, label)
