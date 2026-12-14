module PositivityChecking

%default total

data Tree : Type where
  Node : List Tree -> Tree

sampleTree : Tree
sampleTree = Node [Node [], Node [Node []]]

-- A contravariant declaration `data Bad = Wrap (Bad -> Bool)` is rejected
-- by Idris 2's strict positivity checker.
