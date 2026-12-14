public class LabeledExits {
    public static int[] findInGrid(int[][] grid, int target) {
        int foundRow = -1;
        int foundCol = -1;
        outer:
        for (int row = 0; row < grid.length; row++) {
            for (int col = 0; col < grid[row].length; col++) {
                if (grid[row][col] == target) {
                    foundRow = row;
                    foundCol = col;
                    break outer;
                }
            }
        }
        return new int[] { foundRow, foundCol };
    }
}
