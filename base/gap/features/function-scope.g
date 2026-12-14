PickLabel := function(flag)
    local label;
    if flag then
        label := "enabled";
    else
        label := "disabled";
    fi;
    return label;
end;

Print(PickLabel(true), "\n");
