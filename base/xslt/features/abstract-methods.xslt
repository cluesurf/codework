<?xml version="1.0" encoding="UTF-8"?>
<xsl:package name="http://example.com/shape" package-version="1.0" version="3.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:xs="http://www.w3.org/2001/XMLSchema"
  xmlns:shape="http://example.com/shape"
  exclude-result-prefixes="xs shape">

  <!-- Calling shape:summary before overriding shape:area raises XTDE3052. -->
  <xsl:function name="shape:area" visibility="abstract" as="xs:double">
    <xsl:param name="rectangle" as="map(xs:string, xs:double)"/>
  </xsl:function>

  <xsl:function name="shape:summary" visibility="public" as="xs:string">
    <xsl:param name="rectangle" as="map(xs:string, xs:double)"/>
    <xsl:sequence select="'area=' || format-number(shape:area($rectangle), '0.0')"/>
  </xsl:function>

  <!-- A using package overrides shape:area via xsl:use-package and xsl:override
       returning $rectangle?width * $rectangle?height so (4.0, 5.0) yields "area=20.0". -->
</xsl:package>
