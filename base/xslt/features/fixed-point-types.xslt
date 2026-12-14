<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:xs="http://www.w3.org/2001/XMLSchema"
  xmlns:fin="http://example.com/finance"
  exclude-result-prefixes="xs fin">
  <xsl:output method="text" encoding="UTF-8"/>

  <xsl:import-schema namespace="http://example.com/finance">
    <xs:schema targetNamespace="http://example.com/finance">
      <xs:simpleType name="Money">
        <xs:restriction base="xs:decimal">
          <xs:fractionDigits value="2"/>
          <xs:minInclusive value="0.00"/>
          <xs:maxInclusive value="1000.00"/>
        </xs:restriction>
      </xs:simpleType>
    </xs:schema>
  </xsl:import-schema>

  <xsl:template name="xsl:initial-template">
    <xsl:variable name="sum" as="fin:Money" select="fin:Money(fin:Money(12.50) + fin:Money(3.75))"/>
    <xsl:variable name="doubled" as="fin:Money" select="fin:Money(fin:Money(10.00) * 2)"/>
    <xsl:value-of select="(format-number($sum, '0.00'), format-number($doubled, '0.00'))" separator="&#10;"/>
  </xsl:template>
</xsl:stylesheet>
