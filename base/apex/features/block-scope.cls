public class BlockScopeDemo {
    private Integer total = 10;

    public List<Integer> inspectScopes() {
        Integer innerTotal;
        {
            Integer total = 25;
            innerTotal = total;
        }
        return new List<Integer>{ innerTotal, this.total };
    }
}
