% Generate browsable HTML API docs with SWI-Prolog's built-in PlDoc tool:
%   swipl -g "use_module(library(pldoc)), doc_save('built-in-documentation-generator.pl', [doc_root(doc)]), halt"
:- module(pricing, [add_tax/3, main/0]).

%%! add_tax(+Price:number, +Rate:number, -Total:float) is det.
%
%  Computes the final price after applying fractional tax Rate to Price.
%  @arg Price Base item price before tax.
%  @arg Rate Fractional tax rate (for example 0.08 for 8%).
%  @arg Total Final price including tax.
add_tax(Price, Rate, Total) :-
    Total is Price * (1.0 + Rate).

main :-
    add_tax(100, 0.08, Total),
    abs(Total - 108.0) < 1.0e-9,
    format('total = ~2f~n', [Total]).
