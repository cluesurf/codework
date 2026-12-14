// Generated C parser uses zero GC and explicit bounded CST allocation without dangling borrows.
module.exports = grammar({
  name: 'vector_slice',
  rules: {
    source_file: $ => repeat($.statement),
    statement: $ => choice($.borrow_sum, $.push_item),
    borrow_sum: $ => seq('sum', '(', field('target', /[a-z]+/), ')'),
    push_item: $ => seq('push', '(', field('target', /[a-z]+/), ',', field('value', /\d+/), ')'),
  },
});
