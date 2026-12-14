namespace Example {
    operation MockLock(flag : Qubit) : Unit is Adj {
        body (...) {
            Message("acquired");
            X(flag);
        }
        adjoint (...) {
            X(flag);
            Message("released");
        }
    }

    @EntryPoint()
    operation Main() : Unit {
        use flag = Qubit();
        within {
            MockLock(flag);
        } apply {
            Message("work");
        }
    }
}
