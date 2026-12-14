breed [ people person ]
undirected-link-breed [ friendships friendship ]

to-report check-friendship
  clear-all
  let alice nobody
  let bob nobody
  let carol nobody
  create-people 1 [ set alice self ]
  create-people 1 [ set bob self ]
  create-people 1 [ set carol self ]
  ask alice [ create-friendship-with bob ]
  let bob-knows-alice [ friendship-neighbor? alice ] of bob
  let alice-knows-carol [ friendship-neighbor? carol ] of alice
  report (list bob-knows-alice alice-knows-carol)
end
