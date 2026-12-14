eff Flip {
    def flip(): Bool
}

def chooseSum(): Int32 \ Flip =
    let first = if (Flip.flip()) 10 else 1;
    let second = if (Flip.flip()) 10 else 1;
    first + second

def allChoices(f: Unit -> a \ Flip): List[a] =
    run {
        f() :: Nil
    } with handler Flip {
        def flip(resume) =
            List.append(resume(true), resume(false))
    }

def main(): Unit \ IO =
    println(allChoices(chooseSum))
