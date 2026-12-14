local pkg = {
  name: 'app',
  version: '2.0',
  tag: self.name + '-' + self.version,
};

{
  pkg: pkg,
  tag: pkg.tag,   // "app-2.0"
}
