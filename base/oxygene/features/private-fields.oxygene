namespace PrivateFieldsDemo;

type
  SecretCounter = public class
  private
    fCount: Integer := 0;
  public
    method Next: Integer;
    begin
      inc(fCount);
      exit fCount;
    end;
  end;

method Run: tuple of (Integer, Integer);
begin
  var counter := new SecretCounter;
  exit (counter.Next, counter.Next);
end;

end.
