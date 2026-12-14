<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:xs="http://www.w3.org/2001/XMLSchema"
  xmlns:local="http://example.com/local"
  exclude-result-prefixes="xs local">
  <xsl:output method="text" encoding="UTF-8"/>

  <!-- XPath if/then/else guarantees short-circuit branch skipping without raising right-hand errors. -->
  <xsl:function name="local:safe-divides" as="xs:boolean">
    <xsl:param name="divisor" as="xs:integer"/>
    <xsl:param name="dividend" as="xs:integer"/>
    <xsl:sequence select="if ($divisor ne 0) then ($dividend mod $divisor eq 0) else false()"/>
  </xsl:function>

  <xsl:function name="local:probe-error" as="xs:boolean">
    <xsl:sequence select="error(xs:QName('local:probe'), 'should not evaluate')"/>
  </xsl:function>

  <xsl:template name="xsl:initial-template">
    <xsl:variable name="skipped" as="xs:boolean"
      select="if (true()) then true() else local:probe-error()"/>
    <xsl:value-of select="(local:safe-divides(0, 10), $skipped)" separator="&#10;"/>
  </xsl:template>
</xsl:stylesheet>
