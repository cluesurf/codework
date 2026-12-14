namespace Csv;
type
  Formatter = public static class
  public
    method Format(x: String): String; begin exit x + ','; end;
  end;

namespace Tsv;
type
  Formatter = public static class
  public
    method Format(x: String): String; begin exit x + #9; end;
  end;

namespace App;
method Run: tuple of (String, String);
begin
  exit (Csv.Formatter.Format('a'), Tsv.Formatter.Format('a'));
end;

end.
