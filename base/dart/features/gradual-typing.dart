dynamic loadRaw(bool valid) => valid ? 21 : 'bad';

int doubleCount(int count) => count * 2;

void main() {
  print(doubleCount(loadRaw(true)));
  try {
    print(doubleCount(loadRaw(false)));
  } on TypeError {
    print('runtime contract error');
  }
}
