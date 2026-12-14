globals [ sign-log ]

to record-sign [ n ]
  (ifelse
    n > 0 [ set sign-log lput "pos" sign-log ]
    n = 0 [ set sign-log lput "zero" sign-log ]
    [ set sign-log lput "neg" sign-log ])
end
