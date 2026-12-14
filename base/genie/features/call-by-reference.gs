[indent=4]

def swap_values (ref left : int, ref right : int)
    holder : int = left
    left = right
    right = holder

init
    alpha : int = 10
    beta : int = 25
    swap_values (ref alpha, ref beta)
    print ("alpha=%d beta=%d", alpha, beta)
