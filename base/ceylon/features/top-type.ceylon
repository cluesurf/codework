String describeAny(Anything item)
        => if (exists item) then item.string else "null";

shared void run() {
    print(describeAny(42));
    print(describeAny("ok"));
    print(describeAny(true));
}
