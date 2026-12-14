function result = pickLabel(flag)
    if flag then
        label = "enabled";
    else
        label = "disabled";
    end
    result = label;
endfunction

disp([pickLabel(%t), pickLabel(%f)]);
