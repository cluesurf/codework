data work.sign_log;
    length label $ 4;
    do n = 5, 0, -3;
        if n > 0 then label = 'pos';
        else if n = 0 then label = 'zero';
        else label = 'neg';
        output;
    end;
run;
