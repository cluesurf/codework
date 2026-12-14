Integer oddSquareSum({Integer*} numbers)
        => numbers
            .filter((Integer n) => n % 2 != 0)
            .map((Integer n) => n * n)
            .fold(0)((Integer total, Integer item) => total + item);

shared void run() {
    print(oddSquareSum([1, 2, 3, 4, 5]));
}
