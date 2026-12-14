|| Miranda's tracing collector preserves live chains and reclaims cyclic garbage
chain ::= Link [char] chain | End

head_chain :: chain
head_chain = Link "head" (Link "middle" (Link "tail" End))

|| Cyclic local graphs become unreachable once unused and are traced away
surviving_name :: [char]
surviving_name = label head_chain
  where
    orphan_a = Link "orphanA" orphan_b
    orphan_b = Link "orphanB" orphan_a
    label (Link name _) = name
    label End           = "empty"
