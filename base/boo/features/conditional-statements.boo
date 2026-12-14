import System.Collections.Generic

def recordSign(number as int, log as List[of string]):
    if number > 0:
        log.Add("pos")
    elif number == 0:
        log.Add("zero")
    else:
        log.Add("neg")

entries = List[of string]()
recordSign(4, entries)
recordSign(0, entries)
recordSign(-9, entries)
print(join(entries, ", "))  # pos, zero, neg
