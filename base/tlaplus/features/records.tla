---- MODULE Records ----
EXTENDS Sequences, TLC

Book == [title |-> "SICP", pages |-> 657]

BookSummary(b) ==
    b.title \o " (" \o ToString(b.pages) \o " pages)"

Result == BookSummary(Book)
====
