import std.stdio : writeln;
import std.typecons : Tuple, tuple;

Tuple!(ptrdiff_t, ptrdiff_t) findInGrid(const(int[])[] grid, int target) {
    ptrdiff_t foundRow = -1;
    ptrdiff_t foundColumn = -1;
    outer: foreach (row, line; grid) {
        foreach (column, cell; line) {
            if (cell == target) {
                foundRow = cast(ptrdiff_t) row;
                foundColumn = cast(ptrdiff_t) column;
                break outer;
            }
        }
    }
    return tuple(foundRow, foundColumn);
}

void main() {
    auto found = findInGrid([[1, 2, 3], [4, 5, 6]], 5);
    auto missed = findInGrid([[1, 2], [3, 4]], 9);
    writeln(found[0], ",", found[1], " ", missed[0], ",", missed[1]);
}
