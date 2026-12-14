class LabeledExits {
    //@ requires grid != null;
    //@ ensures \result.length == 2;
    //@ pure
    static int[] findInGrid(int[][] grid, int target) {
        int foundRow = -1;
        int foundColumn = -1;
        outer:
        for (int row = 0; row < grid.length; row++) {
            for (int column = 0; column < grid[row].length; column++) {
                if (grid[row][column] == target) {
                    foundRow = row;
                    foundColumn = column;
                    break outer;
                }
            }
        }
        return new int[] { foundRow, foundColumn };
    }

    public static void main(String[] args) {
        int[] hit = findInGrid(new int[][] { { 1, 2, 3 }, { 4, 5, 6 } }, 5);
        int[] miss = findInGrid(new int[][] { { 1, 2 }, { 3, 4 } }, 9);
        System.out.println("(" + hit[0] + ", " + hit[1] + ") (" + miss[0] + ", " + miss[1] + ")");
    }
}
