my %scores = (
    ada => 95,
    lin => 88,
    sam => 91,
);
%scores<lin> = 92;

say %scores<lin>;
say %scores<ada>;
