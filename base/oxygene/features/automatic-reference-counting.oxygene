namespace ArcDemo;

uses
  RemObjects.Elements.RTL;

type
  TrackedBuffer = public class
  private
    fLabel: String;
    fLog: List<String>;
  public
    constructor(aLabel: String; aLog: List<String>); begin fLabel := aLabel; fLog := aLog; end;
    finalizer; begin fLog.Add(fLabel); end;
  end;

method Run(log: List<String>);
begin
  var first: strong TrackedBuffer := new TrackedBuffer('alpha', log);
  var second: strong TrackedBuffer := first;
  first := nil;  // still alive via second
  second := nil; // reference count hits 0, finalizer appends 'alpha'
end;

end.
