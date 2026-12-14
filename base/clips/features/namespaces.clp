; defmodule namespaces let identically named functions coexist via :: qualification.
(defmodule CSV (export ?ALL))
(deffunction format-row (?a ?b)
  (str-cat ?a "," ?b))

(defmodule TSV (export ?ALL))
(deffunction format-row (?a ?b)
  (format nil "%s%t%s" ?a ?b))

(defmodule APP
  (import CSV ?ALL)
  (import TSV ?ALL))

(printout t (CSV::format-row "a" "b") crlf)
(printout t (TSV::format-row "a" "b") crlf)
