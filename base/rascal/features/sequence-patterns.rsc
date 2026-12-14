module SequencePatterns

int endsSum([int first, *_, int last]) = first + last;
int endsSum([int only]) = only;
int endsSum([]) = 0;

list[int] demoEnds() = [endsSum([2, 9, 4, 8]), endsSum([5]), endsSum([])];
