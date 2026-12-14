firstEven := method(numbers,
    numbers foreach(number,
        if(number % 2 == 0, return number)
    )
    -1
)

firstEven(list(1, 3, 8, 10)) println // 8
firstEven(list(1, 3, 5)) println     // -1
