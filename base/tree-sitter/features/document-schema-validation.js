module.exports = grammar({
  name: 'invoice_schema',
  rules: {
    source_file: $ => $.invoice,
    invoice: $ => seq('<invoice', $.id_attribute, '>', repeat1($.item), '</invoice>'),
    id_attribute: $ => seq('id', '=', '"', field('id', /[^"]+/), '"'),
    item: $ => seq('<item>', field('amount', /\d+(\.\d+)?/), '</item>'),
  },
});
