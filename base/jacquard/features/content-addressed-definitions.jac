-- Canonical hashing indexes definitions by resolved syntax tree, not names
double(x) = x * 2
quad(x) = double(double(x))

-- Renaming double -> times_two preserves quad's canonical definition hash
times_two(x) = x * 2
quad-renamed(x) = times_two(times_two(x))
