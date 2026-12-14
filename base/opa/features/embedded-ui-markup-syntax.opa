function xhtml userBadge(string name, bool active) {
  if (active) {
    <div class="badge"><span>{name}</span></div>
  } else {
    <div class="badge inactive"><span>{name}</span></div>
  }
}

badge = userBadge("Ada", true);
println(Xhtml.to_string(badge));
