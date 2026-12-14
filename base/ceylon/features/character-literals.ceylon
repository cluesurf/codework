Integer codePoint(Character character) => character.integer;

shared void run() {
    Character letter = 'A';
    Character omega = 'Ω';
    print(codePoint(letter));
    print(codePoint(omega));
}
