<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  exclude-result-prefixes="#all">
  <xsl:output method="text" encoding="UTF-8"/>

  <xsl:template name="xsl:initial-template">
    <xsl:variable name="document">
      <snippet>
        <title>A &amp; B</title>
        <formula><![CDATA[x < y && y > 0]]></formula>
      </snippet>
    </xsl:variable>
    <xsl:value-of select="(string($document/snippet/title), string($document/snippet/formula))" separator="&#10;"/>
  </xsl:template>
</xsl:stylesheet>
