local user = {
  name: 'Ada',
  role: 'admin',
  greet():: 'Hello, ' + self.name,
};

{
  greeting: user.greet(),   // "Hello, Ada"
  role: user.role,          // "admin"
}
