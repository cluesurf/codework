<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:xs="http://www.w3.org/2001/XMLSchema"
  xmlns:local="http://example.com/local"
  exclude-result-prefixes="xs local">
  <xsl:output method="text" encoding="UTF-8"/>

  <xsl:function name="local:find-nick" as="xs:string?">
    <xsl:param name="identifier" as="xs:integer"/>
    <xsl:sequence select="if ($identifier eq 1) then 'ada' else ()"/>
  </xsl:function>

  <xsl:function name="local:nick-length" as="xs:integer">
    <xsl:param name="identifier" as="xs:integer"/>
    <xsl:variable name="nick" as="xs:string?" select="local:find-nick($identifier)"/>
    <xsl:sequence select="if (exists($nick)) then string-length($nick) else 0"/>
  </xsl:function>

  <xsl:template name="xsl:initial-template">
    <xsl:value-of select="(local:nick-length(1), local:nick-length(9))" separator="&#10;"/>
  </xsl:template>
</xsl:stylesheet>
