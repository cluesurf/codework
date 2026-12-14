namespace TracingGcDemo;

type
  Node = public class
  public
    property Name: String;
    property Next: nullable Node;
  end;

method Run: String;
begin
  var head := new Node(Name := 'head', Next := new Node(Name := 'middle', Next := new Node(Name := 'tail')));
  var orphanA := new Node(Name := 'a');
  var orphanB := new Node(Name := 'b', Next := orphanA);
  orphanA.Next := orphanB;
  orphanA := nil;
  orphanB := nil;
  GC.Collect;
  exit head.Next.Next.Name;
end;

end.
