public class LabeledExits {
    static String find(int[][] grid, int target) {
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
        return "(" + foundRow + ", " + foundCol + ")";
    }

    public static void main(String[] args) {
        int[][] grid = {{1, 2, 3}, {4, 5, 6}};
        System.out.println(find(grid, 5) + " " + find(grid, 9));
    }
}
