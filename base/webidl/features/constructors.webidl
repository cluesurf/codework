// Explicit constructor operation with validated readonly geometry fields
[Exposed=(Window, Worker)]
interface Rectangle {
  constructor(double width, double height);
  readonly attribute double width;
  readonly attribute double height;
  readonly attribute double area;
};
