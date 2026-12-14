meta:
  id: book_catalog
  endian: le
seq:
  - id: featured
    type: book
types:
  book:
    seq:
      - id: title
        type: strz
        encoding: UTF-8
      - id: pages
        type: u4
    instances:
      summary:
        value: 'title + " (" + pages.to_s + " pages)"'
