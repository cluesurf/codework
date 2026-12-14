book:`title`pages!("SICP";657)

formatBook:{[entry]
  entry[`title]," (",($entry[`pages])," pages)"}

formatBook book   / "SICP (657 pages)"
