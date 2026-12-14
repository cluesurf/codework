// Keep a module inside a qualified environment and bind only the chosen symbols.
stats = environment {
    minimum(a, b) = min(a, b);
    maximum(a, b) = max(a, b);
    absolute(x) = abs(x);
};

// Selectively import `minimum` and `maximum`, leaving `absolute` out of scope
minimum = stats.minimum;
maximum = stats.maximum;

// Referencing `absolute(-3)` here is a compile-time undefined symbol error.
// minimum(3, 7) -> 3, maximum(3, 7) -> 7
process = minimum(3, 7), maximum(3, 7);
