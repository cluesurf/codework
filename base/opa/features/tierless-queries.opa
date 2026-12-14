type Person = { string name, string department }

database company {
  Person /people[{name}]
}

function list(string) engineeringNames() {
  // Compiled into a single server-side query over /company/people.
  dbset(Person, _) rows = /company/people[department == "Eng"];
  List.map(function(p) { p.name }, Iter.to_list(DbSet.iterator(rows)))
}

/company/people["Ada"] <- { name: "Ada", department: "Eng" };
/company/people["Ben"] <- { name: "Ben", department: "Ops" };
/company/people["Cam"] <- { name: "Cam", department: "Eng" };

println(String.concat(", ", engineeringNames()));
