<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:xs="http://www.w3.org/2001/XMLSchema"
  xmlns:csv="http://example.com/csv"
  xmlns:tsv="http://example.com/tsv"
  exclude-result-prefixes="xs csv tsv">
  <xsl:output method="text" encoding="UTF-8"/>

  <xsl:function name="csv:format" as="xs:string">
    <xsl:param name="fields" as="xs:string*"/>
    <xsl:sequence select="string-join($fields, ',')"/>
  </xsl:function>

  <xsl:function name="tsv:format" as="xs:string">
    <xsl:param name="fields" as="xs:string*"/>
    <xsl:sequence select="string-join($fields, '&#9;')"/>
  </xsl:function>

  <xsl:template name="xsl:initial-template">
    <xsl:value-of select="(csv:format(('a', 'b')), tsv:format(('a', 'b')))" separator="&#10;"/>
  </xsl:template>
</xsl:stylesheet>
