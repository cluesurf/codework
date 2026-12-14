function xhtml renderSafeMarkup(string untrusted, string rawUrl) {
  safeHref = if (String.has_prefix("https://", rawUrl)) {
    rawUrl
  } else {
    "#blocked"
  };
  // Opa's typed xhtml literals automatically escape text and attribute values.
  <div>
    <p>{untrusted}</p>
    <a href={safeHref}>Visit</a>
  </div>
}

untrusted = "<script>alert(1)</script>";
rendered = renderSafeMarkup(untrusted, "javascript:alert(1)");
println(Xhtml.to_string(rendered));
