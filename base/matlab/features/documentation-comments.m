% MATLAB associates the contiguous '%' comment block below the signature with help/doc
assert(double(6) == 12);

function out = double(n)
%DOUBLE Return twice the given numeric value.
%   OUT = DOUBLE(N) returns 2 * N.
%
%   Parameters:
%       n   - input number
%   Returns:
%       out - doubled value 2 * n
    out = 2 * n;
end
