// Tagged union carrying a discriminant tag and variant payload
struct CirclePayload {
  1: required double radius,
}

struct RectPayload {
  1: required double width,
  2: required double height,
}

union Shape {
  1: CirclePayload circle,
  2: RectPayload rect,
}

service AreaService {
  double area(1: required Shape shape),
}
