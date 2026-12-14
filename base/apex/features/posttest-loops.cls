public class DigitCounter {
    public static Integer countDigits(Integer n) {
        Integer digits = 0;
        do {
            n = n / 10;
            digits++;
        } while (n != 0);
        return digits;
    }
}
