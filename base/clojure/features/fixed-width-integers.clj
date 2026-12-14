(let [small (byte 127)
      port (char 65535)
      counter (long 1000000000000)]
  (println {:small small :bytes Byte/BYTES})
  (println {:port (int port) :bytes Character/BYTES})
  (println {:counter counter :bytes Long/BYTES}))
