String classifyScore(Integer score)
        => switch (score)
           case (100) "perfect"
           else if (score in 80..99) then "strong"
           else if (score in 60..79) then "passing"
           else "retry";

shared void run() {
    print(classifyScore(100));
    print(classifyScore(88));
    print(classifyScore(65));
    print(classifyScore(42));
}
