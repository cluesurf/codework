module ExceptionsDemo

import String;
import Exception;

int parsePositive(str text) {
    int n = toInt(text);
    if (n <= 0) {
        throw IllegalArgument(text, "must be positive");
    }
    return n;
}

int safeParse(str text) {
    try {
        return parsePositive(text);
    } catch IllegalArgument(_, _): {
        return 0;
    }
}
