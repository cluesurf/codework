Integer sumThree(Integer first, Integer second, Integer third)
        => first + second + third;

shared void run() {
    [Integer, Integer, Integer] numbers = [4, 5, 6];
    print(sumThree(*numbers));
    print(sumThree(*[10, -3, 2]));
}
