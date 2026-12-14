% Built-in help/doc and publish("addTax.m", "html") build API docs from header comments
assert(abs(addTax(100, 0.08) - 108) < 1e-12);

function total = addTax(price, rate)
%ADDTAX Compute price including fractional sales tax.
%   TOTAL = ADDTAX(PRICE, RATE) returns PRICE * (1 + RATE).
%
%   Example:
%       addTax(100, 0.08)
    total = price * (1 + rate);
end
