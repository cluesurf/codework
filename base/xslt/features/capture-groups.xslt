<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:xs="http://www.w3.org/2001/XMLSchema"
  xmlns:local="http://example.com/local"
  exclude-result-prefixes="xs local">
  <xsl:output method="text" encoding="UTF-8"/>

  <xsl:function name="local:reformat-date" as="xs:string">
    <xsl:param name="iso-date" as="xs:string"/>
    <xsl:analyze-string select="$iso-date" regex="^(\d{{4}})-(\d{{2}})-(\d{{2}})$">
      <xsl:matching-substring>
        <xsl:sequence select="regex-group(2) || '/' || regex-group(3) || '/' || regex-group(1)"/>
      </xsl:matching-substring>
      <xsl:non-matching-substring>
        <xsl:sequence select="."/>
      </xsl:non-matching-substring>
    </xsl:analyze-string>
  </xsl:function>

  <xsl:template name="xsl:initial-template">
    <xsl:value-of select="(local:reformat-date('2026-12-13'), local:reformat-date('1999-01-05'))" separator="&#10;"/>
  </xsl:template>
</xsl:stylesheet>
