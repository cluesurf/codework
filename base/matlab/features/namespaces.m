% MATLAB namespaces live in '+' folders (+csv/format.m and +tsv/format.m)
% +csv/format.m
function out = format(fields)
    out = join(fields, ",");
end

% +tsv/format.m
function out = format(fields)
    out = join(fields, sprintf("\t"));
end

% Caller qualifies each namespace explicitly:
% csvLine = csv.format(["a", "b"]);  % "a,b"
% tsvLine = tsv.format(["a", "b"]);  % "a\tb"
