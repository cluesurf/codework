; CLIPS integers are 64-bit signed values; slot ranges enforce exact narrow widths.
(deftemplate fixed-ints
  (slot small (type INTEGER) (range -128 127))
  (slot port (type INTEGER) (range 0 65535))
  (slot counter (type INTEGER)))

(deffunction show-widths ()
  (bind ?f (assert (fixed-ints (small 127) (port 65535) (counter 1000000000000))))
  (printout t "Int8(1B)=" (fact-slot-value ?f small) crlf)
  (printout t "UInt16(2B)=" (fact-slot-value ?f port) crlf)
  (printout t "Int64(8B)=" (fact-slot-value ?f counter) crlf))

(show-widths)
