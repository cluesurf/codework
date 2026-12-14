% MATLAB numeric literals forbid underscores; str2double parses grouped digits
fromCommas = str2double("1,000,000");
fromUnderscores = str2double(erase("1_000_000", "_"));
plainMillion = 1000000;

assert(fromCommas == plainMillion);
assert(fromUnderscores == plainMillion);
disp(fromCommas == 1000000);
