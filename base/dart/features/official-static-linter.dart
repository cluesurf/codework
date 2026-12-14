// Run Dart's official analyzer and linter with: dart analyze
// analysis_options.yaml includes: package:lints/recommended.yaml
bool checkFlag(bool flag) {
  // Warning examples caught by dart analyze:
  // final temp = 5;           // unused_local_variable
  // return flag == true;      // unnecessary_bool_literal_in_conditional
  return flag;
}

void main() {
  print(checkFlag(true));
}
