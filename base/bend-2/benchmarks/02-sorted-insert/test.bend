import code

def sample() -> NatList:
  Cons{1n, Cons{4n, Cons{7n, Nil{}}}}

def verify_sorted() -> Bool{is_sorted(insert_sorted(5n, sample())) == True{}}:
  finally

def verify_value() -> NatList{insert_sorted(5n, sample()) == Cons{1n, Cons{4n, Cons{5n, Cons{7n, Nil{}}}}}}:
  finally

def verify_membership() -> Bool{member(5n, insert_sorted(5n, sample())) == True{}}:
  rewrite insert_membership(5n, 5n, sample())
  finally

def main() -> Bool:
  is_sorted(insert_sorted(5n, sample()))
