// Return directly from an enclosing named function inside a closure
def each(items, body):
    for(items) item:
        body(item)

def find_negative(nums: [int]) -> int:
    each(nums) n:
        if n < 0:
            return n from find_negative
    return 0

assert find_negative([4, 2, -7, 9]) == -7
print(find_negative([4, 2, -7, 9]))
