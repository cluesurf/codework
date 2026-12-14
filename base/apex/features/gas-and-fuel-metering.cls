public class GovernorMeterDemo {
    public class BudgetExceededException extends Exception {}

    public static Integer spin(Integer n, Integer cpuBudgetMs) {
        Integer startMs = Limits.getCpuTime();
        Integer total = 0;
        for (Integer i = 0; i < n; i++) {
            if (Limits.getCpuTime() - startMs > cpuBudgetMs) {
                throw new BudgetExceededException('CPU fuel budget exhausted');
            }
            total += i;
        }
        return total;
    }
}
