% Import only min_def and max_def from stats.p, omitting abs_def
include('stats.p', [min_type, min_def, max_type, max_def]).

tff(selective_check, conjecture,
    min(3, 7) = 3 & max(3, 7) = 7 ).
