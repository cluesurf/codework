eff Log {
    def log(entry: String): Unit
}

def applyTwice(fn: a -> a \ ef, x: a): a \ ef =
    fn(fn(x))

def logAndInc(n: Int32): Int32 \ Log =
    Log.log(Int32.toString(n));
    n + 1

def withLog(f: Unit -> a \ Log): (a, List[String]) =
    region rc {
        let entries = MutList.empty(rc);
        let result = run {
            f()
        } with handler Log {
            def log(entry, resume) =
                MutList.push(entry, entries);
                resume()
        };
        (result, MutList.toList(entries))
    }

def main(): Unit \ IO =
    println(applyTwice(x -> x + 1, 3));
    println(withLog(() -> applyTwice(logAndInc, 3)))
