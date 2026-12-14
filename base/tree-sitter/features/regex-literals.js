const SEMVER = /^\d+\.\d+\.\d+$/;
const isValid = SEMVER.test('1.4.2');
const isInvalid = SEMVER.test('v1.4');

module.exports = grammar({
  name: 'semver',
  rules: {
    source_file: $ => seq($.version, optional(String(isValid && !isInvalid))),
    version: $ => /\d+\.\d+\.\d+/,
  },
});
