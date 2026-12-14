Integer describeAny(Anything target)
        => switch (target)
           case (is Integer) target * 2
           case (is String) target.size
           else 0;

shared void run() {
    print(describeAny(21));
    print(describeAny("hello"));
    print(describeAny(true));
}
