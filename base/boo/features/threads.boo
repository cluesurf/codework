import System.Threading

def sumSlice(values as (int)) as int:
    total = 0
    for value in values:
        total += value
    return total

def threadedSum(left as (int), right as (int)) as int:
    partials = array(int, 2)
    firstThread = Thread(ThreadStart({ partials[0] = sumSlice(left) }))
    secondThread = Thread(ThreadStart({ partials[1] = sumSlice(right) }))

    firstThread.Start()
    secondThread.Start()
    firstThread.Join()
    secondThread.Join()
    return partials[0] + partials[1]

print(threadedSum((1, 2, 3), (4, 5, 6)))  # 21
