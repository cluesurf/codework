function total = sumAll(varargin)
    total = 0;
    for k = 1:length(varargin)
        total = total + varargin(k);
    end
endfunction

disp(sumAll(1, 2, 3, 4)); // 10
