public class HexadecimalFloats {
    public static void main(String[] args) {
        double exactHalfPlus = 0x1.8p-1;
        double sixteen = 0x1.0p4;
        System.out.println((exactHalfPlus == 0.75) + " " + exactHalfPlus + " " + sixteen);
    }
}
