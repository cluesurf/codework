// Stratum 0 computes Manager/1 before stratum 1 evaluates `not Manager(x)`.
// Cyclic negation such as `Self(x) :- not Self(x).` is rejected at compile time.
def nonManagers(employees: List[String], managers: List[String]): Vector[String] =
    let empFacts = inject employees into Employee/1;
    let mgrFacts = inject managers into Manager/1;
    let rules = #{
        NonManager(x) :- Employee(x), not Manager(x).
    };
    query empFacts, mgrFacts, rules select x from NonManager(x)

def main(): Unit \ IO =
    let employees = List#{"Ada", "Ben", "Cam"};
    let managers = List#{"Ada"};
    println(nonManagers(employees, managers))
