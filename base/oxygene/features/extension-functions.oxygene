namespace ExtensionsDemo;

type
  StringWordExtensions = public extension class(String)
  public
    method Words: array of String;
    begin
      exit self.Split(' ');
    end;
  end;

method Run: Integer;
begin
  exit 'alpha beta gamma'.Words.Length;
end;

end.
