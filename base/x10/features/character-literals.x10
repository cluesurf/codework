public class CharacterLiterals {
    public static def main(args: Rail[String]) {
        val letter: Char = 'A';
        val omega: Char = 'Ω';

        Console.OUT.println(letter + " -> " + letter.ord());
        Console.OUT.println(omega + " -> " + omega.ord());
    }
}
