import kdrag as kd
import kdrag.smt as smt

Book = kd.Struct("Book", ("title", smt.StringSort()), ("pages", smt.IntSort()))

sicp = Book(smt.StringVal("SICP"), smt.IntVal(657))
title_text = smt.simplify(sicp.title).as_string()
page_count = smt.simplify(sicp.pages).as_long()
summary = f"{title_text} ({page_count} pages)"

assert summary == "SICP (657 pages)"
