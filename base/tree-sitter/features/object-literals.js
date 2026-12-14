const user = {
  name: 'Ada',
  role: 'admin',
  greet() {
    return `Hello, ${this.name}`;
  },
};

module.exports = grammar({
  name: 'user_greeting',
  rules: {
    source_file: $ => token(user.greet()),
  },
});
