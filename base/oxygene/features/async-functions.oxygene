namespace AsyncDemo;

uses
  System.Threading.Tasks;

method FetchGreeting(name: String): Task<String>; async;
begin
  var resolved := await Task.FromResult(name);
  exit $"Hello, {resolved}!";
end;

method Run: Task<String>; async;
begin
  exit await FetchGreeting('Ada');
end;

end.
