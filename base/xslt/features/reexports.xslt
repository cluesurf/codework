<?xml version="1.0" encoding="UTF-8"?>
<xsl:package name="http://example.com/prelude" package-version="1.0" version="3.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:xs="http://www.w3.org/2001/XMLSchema"
  xmlns:math-internal="http://example.com/math-internal"
  xmlns:prelude="http://example.com/prelude"
  exclude-result-prefixes="xs math-internal prelude">

  <!-- Re-export clamp#3 publicly through the facade package while hiding internals. -->
  <xsl:use-package name="http://example.com/math-internal" package-version="1.0">
    <xsl:accept component="function" names="math-internal:clamp#3" visibility="public"/>
    <xsl:accept component="function" names="*" visibility="hidden"/>
  </xsl:use-package>

  <xsl:function name="prelude:clamp" visibility="public" as="xs:integer">
    <xsl:param name="value" as="xs:integer"/>
    <xsl:param name="minimum" as="xs:integer"/>
    <xsl:param name="maximum" as="xs:integer"/>
    <xsl:sequence select="math-internal:clamp($value, $minimum, $maximum)"/>
  </xsl:function>
</xsl:package>
