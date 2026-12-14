def tailPair(items as (int)) as (int):
    return (items[-1], items[-2])

last, secondToLast = tailPair((10, 20, 30, 40, 50))
print("($(last), $(secondToLast))")  # (50, 40)
