class Main {
    static function main() {
        var counter = 5;
        final before = counter++;
        final after = ++counter;
        trace('before=$before after=$after counter=$counter');
    }
}
