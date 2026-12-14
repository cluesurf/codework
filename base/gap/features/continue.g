items := [3, -1, 4, -2, 5];
total := 0;
for item in items do
    if item < 0 then
        continue;
    fi;
    total := total + item;
od;
Print(total, "\n");
