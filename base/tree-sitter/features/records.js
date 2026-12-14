const book = Object.freeze({ title: 'SICP', pages: 657 });
const summary = `${book.title} (${book.pages} pages)`;

module.exports = grammar({
  name: 'book_record',
  rules: {
    source_file: $ => choice($.book, token(summary)),
    book: $ => seq(field('title', /[A-Za-z]+/), '(', field('pages', /\d+/), 'pages', ')'),
  },
});
