# finally guarantees cleanup on both normal and thrown exits
(de runWithCleanup (ShouldFail Log)
   (catch 'err
      (finally (queue Log "closed")
         (queue Log "open")
         (when ShouldFail (throw 'err "boom")) ) ) )

(let Log NIL
   (runWithCleanup T 'Log)
   (prinl Log) )
(bye)
