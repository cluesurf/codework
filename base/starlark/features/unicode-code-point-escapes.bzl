LAMBDA = "\u03BB"
ROCKET = "\U0001F680"
BADGE = "\u03BB \U0001F680"

def check_badge():
    return (BADGE, BADGE == LAMBDA + " " + ROCKET)

print(check_badge())  # ("λ 🚀", True)
