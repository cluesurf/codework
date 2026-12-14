// Root pubspec.yaml:
// workspace: [packages/math_lib, packages/app_bin]
// Member pubspec.yaml files declare: resolution: workspace
// Resolve shared lockfile once with: dart pub get

int add(int left, int right) => left + right;

void main() {
  print(add(2, 3));
}
