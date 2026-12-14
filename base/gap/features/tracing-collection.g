MakeOrphanCycle := function()
    local orphanA, orphanB;
    orphanA := rec(name := "a");
    orphanB := rec(name := "b");
    orphanA.peer := orphanB;
    orphanB.peer := orphanA;
end;

tail := rec(name := "tail");
middle := rec(name := "middle", next := tail);
head := rec(name := "head", next := middle);

MakeOrphanCycle();
GASMAN("collect");
Print(head.next.next.name, "\n");
