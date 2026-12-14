function steps = halvings(n)
    steps = 0;
    while n > 1
        n = floor(n / 2);
        steps = steps + 1;
    end
endfunction

disp([halvings(1), halvings(8)]); // 0  3
