trait Summarizable {
  function Summary(): string
}

class Article extends Summarizable {
  const title: string

  constructor(t: string)
    ensures title == t
  {
    title := t;
  }

  function Summary(): string {
    "Article: " + title
  }
}

function PrintSummary(item: Summarizable): string
{
  item.Summary()
}

method Main() {
  var article := new Article("Notes");
  var line := PrintSummary(article);
  assert line == "Article: Notes";
  print line, "\n";
}
