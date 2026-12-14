<?lasso
define Summarizable => trait {
  require summary()::string
}
define Article => type {
  trait { import Summarizable }
  data public title::string
  public onCreate(title::string) => { .title = #title }
  public summary()::string => { return 'Article: ' + .title }
}
define renderSummary(item::Summarizable)::string => {
  return #item->summary
}

stdoutnl(renderSummary(Article('Signals')))
?>
