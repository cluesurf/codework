public class CharacterLiterals {
    public static int[] codePoints() {
        char letter = 'A';
        char omega = 'Ω';
        int letterCode = letter;
        int omegaCode = omega;
        return new int[] { letterCode, omegaCode }; // { 65, 937 }
    }
}
