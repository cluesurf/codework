<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  exclude-result-prefixes="#all">
  <xsl:output method="text" encoding="UTF-8"/>

  <xsl:template match="person[. eq 'Ben']">
    <xsl:value-of select="(parent::department/@name, preceding-sibling::person[1]/text())" separator="&#10;"/>
  </xsl:template>

  <xsl:template name="xsl:initial-template">
    <xsl:variable name="company">
      <company>
        <department name="Eng">
          <person>Ada</person>
          <person>Ben</person>
        </department>
      </company>
    </xsl:variable>
    <xsl:apply-templates select="$company/company/department/person[. eq 'Ben']"/>
  </xsl:template>
</xsl:stylesheet>
