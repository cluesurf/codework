module DeclarativeJoin

import List;

lrel[int, str, int] people = [<1, "Ada", 10>, <2, "Ben", 20>, <3, "Cam", 10>];
rel[int, str] departments = {<10, "Eng">, <20, "Ops">};

lrel[str, str] peopleWithDepartments() {
    return [<name, deptName>
        | <int _, str name, int deptId> <- people,
          <deptId, str deptName> <- departments];
}
