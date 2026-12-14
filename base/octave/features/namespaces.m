# Package files on the Octave load path:
#   +csv/format.m -> function out = format(x); out = sprintf("\"%s\"", x); endfunction
#   +tsv/format.m -> function out = format(x); out = sprintf("%s\t", x); endfunction

function main()
  a = csv.format("alpha");
  b = tsv.format("alpha");
  printf("csv=%s tsv=%s\n", a, b);
endfunction

main();
