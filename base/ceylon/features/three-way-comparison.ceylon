Integer comparisonSign(Comparison order)
        => switch (order)
           case (smaller) -1
           case (equal) 0
           case (larger) 1;

shared void run() {
    print("3<=>7: ``3 <=> 7`` (``comparisonSign(3 <=> 7)``)");
    print("5<=>5: ``5 <=> 5`` (``comparisonSign(5 <=> 5)``)");
    print("9<=>2: ``9 <=> 2`` (``comparisonSign(9 <=> 2)``)");
}
