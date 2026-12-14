class User extends string {
  User() { this = "Ada" or this = "Ben" }
  string getName() { result = this }
}

predicate isUser(string value) {
  value instanceof User
}

from string x
where x = "Ada" and isUser(x)
select x.(User).getName()
