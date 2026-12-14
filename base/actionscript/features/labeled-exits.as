package demo {
    public class MatrixSearch {
        public static function findCell(grid:Array, target:int):Array {
            var found:Array = [-1, -1];
            outer: for (var r:int = 0; r < grid.length; r++) {
                for (var c:int = 0; c < grid[r].length; c++) {
                    if (grid[r][c] == target) {
                        found = [r, c];
                        break outer;
                    }
                }
            }
            return found;
        }
    }
}
