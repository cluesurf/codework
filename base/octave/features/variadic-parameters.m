function total = sumAll(varargin)
  total = 0;
  for k = 1:length(varargin)
    total += varargin{k};
  endfor
endfunction

printf("%d\n", sumAll(1, 2, 3, 4));
