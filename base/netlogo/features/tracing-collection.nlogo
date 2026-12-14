; Reachable agent graphs persist while unreachable objects are reclaimed by JVM tracing GC.
breed [ nodes node ]

to-report demo-reachability
  clear-all
  let head nobody
  create-nodes 1 [ set head self ]
  create-nodes 1 [ create-link-from head ]
  let orphan-a ["a"]
  let orphan-b (list "b" orphan-a)
  set orphan-a nobody
  set orphan-b nobody
  report (list is-turtle? head count link-neighbors-of-head head)
end

to-report link-neighbors-of-head [ h ]
  report [ out-link-neighbors ] of h
end
