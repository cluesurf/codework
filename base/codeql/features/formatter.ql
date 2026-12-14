// Formatted canonically via: codeql query format -i greet.ql
bindingset[name]
string greet(string name) {
  result = "Hello, " + name + "!"
}

from string who
where who = "Ada"
select greet(who)
