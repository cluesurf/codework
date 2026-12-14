def bumpSlot(counts as (int), getIndex as callable() as int):
    counts[getIndex()] += 5

counts = (10, 20)
callCounter = 0
getIndex = def() as int:
    callCounter += 1
    return 1

bumpSlot(counts, getIndex)
formatted = join(counts, ", ")
print("counts=[$(formatted)], calls=$(callCounter)")  # counts=[10, 25], calls=1
