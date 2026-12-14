;;; -*- lexical-binding: t; -*-

(defun reformat-date (iso-date)
  (if (string-match
       "\\`\\([0-9]\\{4\\}\\)-\\([0-9]\\{2\\}\\)-\\([0-9]\\{2\\}\\)\\'"
       iso-date)
      (format "%s/%s/%s"
              (match-string 2 iso-date)
              (match-string 3 iso-date)
              (match-string 1 iso-date))
    iso-date))

(princ (format "%s\n" (reformat-date "2026-12-13")))
(princ (format "%s\n" (reformat-date "1999-01-05")))
