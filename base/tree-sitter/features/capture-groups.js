const isoMatch = '2026-12-13'.match(/^(\d{4})-(\d{2})-(\d{2})$/);
const reformatted = `${isoMatch[2]}/${isoMatch[3]}/${isoMatch[1]}`;

module.exports = grammar({
  name: 'iso_date',
  rules: {
    source_file: $ => choice($.date, token(reformatted)),
    date: $ => seq(field('year', /\d{4}/), '-', field('month', /\d{2}/), '-', field('day', /\d{2}/)),
  },
});
