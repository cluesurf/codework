// Default string values and string enums use quoted WebIDL string literals
dictionary GreetingConfig {
  DOMString greeting = "Hello, world";
  USVString recipient = "Ada";
};

[Exposed=Window]
interface GreetingBanner {
  readonly attribute DOMString greeting;
};
