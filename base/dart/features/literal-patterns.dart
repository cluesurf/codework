String httpLabel(int code) => switch (code) {
      200 => 'ok',
      404 => 'not_found',
      500 => 'server_error',
      _ => 'other',
    };

void main() {
  print(httpLabel(200));
  print(httpLabel(404));
  print(httpLabel(418));
}
