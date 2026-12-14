namespace QueryDemo;

uses
  System.Linq;

type
  Employee = public record
  public
    Name, Department: String;
    Salary: Integer;
  end;

method TopEngineers: array of String;
begin
  var staff := [
    new Employee(Name := 'Ada', Department := 'Eng', Salary := 140),
    new Employee(Name := 'Ben', Department := 'Ops', Salary := 95),
    new Employee(Name := 'Cam', Department := 'Eng', Salary := 110)
  ];
  exit (from e in staff where e.Department = 'Eng' order by e.Salary desc select e.Name).ToArray;
end;

end.
