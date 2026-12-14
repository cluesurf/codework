class Main {
    static function blockScopeDemo():{innerTotal:Int, outerTotal:Int} {
        var total = 10;
        var innerTotal = 0;
        {
            var total = 25;
            innerTotal = total;
        }
        return {innerTotal: innerTotal, outerTotal: total};
    }

    static function main() {
        final result = blockScopeDemo();
        trace(result.innerTotal + ", " + result.outerTotal);
    }
}
