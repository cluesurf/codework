<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
  <xsl:output method="text" encoding="UTF-8"/>

  <xsl:template match="/suite">
    <xsl:for-each select="record[@status = 'pass' and number(median_microseconds) &lt; 50000]">
      <xsl:sort select="number(median_microseconds)" data-type="number" order="ascending"/>
      <xsl:sort select="@language" data-type="text" order="ascending"/>
      <xsl:sort select="@benchmark" data-type="text" order="ascending"/>
      <xsl:value-of select="@language"/>
      <xsl:text>&#9;</xsl:text>
      <xsl:value-of select="@benchmark"/>
      <xsl:text>&#9;</xsl:text>
      <xsl:value-of select="median_microseconds"/>
      <xsl:text>&#10;</xsl:text>
    </xsl:for-each>
  </xsl:template>
</xsl:stylesheet>
