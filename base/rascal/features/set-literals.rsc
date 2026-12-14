module SetLiterals

import Set;

int uniqueTagCount() {
    set[str] tags = {"red", "blue", "red", "green"};
    return size(tags);
}
