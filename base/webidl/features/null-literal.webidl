// Dedicated null literal as default for nullable attributes and parameters
dictionary ProfileOptions {
  DOMString? nickname = null;
};

[Exposed=Window]
interface UserProfile {
  attribute DOMString? nickname;
  DOMString displayName(optional DOMString? nickname = null);
};
