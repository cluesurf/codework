<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:err="http://www.w3.org/2005/xqt-errors"
  exclude-result-prefixes="xs err">
  <xsl:output method="text" encoding="UTF-8"/>

  <xsl:import-schema>
    <xs:schema>
      <xs:element name="invoice">
        <xs:complexType>
          <xs:sequence><xs:element name="item" type="xs:decimal" minOccurs="1" maxOccurs="unbounded"/></xs:sequence>
          <xs:attribute name="id" type="xs:string" use="required"/>
        </xs:complexType>
      </xs:element>
    </xs:schema>
  </xsl:import-schema>

  <xsl:template name="xsl:initial-template">
    <xsl:variable name="valid" as="document-node()"><xsl:document validation="strict"><invoice id="inv-1"><item>49.50</item></invoice></xsl:document></xsl:variable>
    <xsl:variable name="invalid-status" as="xs:string">
      <xsl:try>
        <xsl:variable name="checked" as="document-node()"><xsl:document validation="strict"><invoice><item>49.50</item></invoice></xsl:document></xsl:variable>
        <xsl:sequence select="if (exists($checked)) then 'valid' else 'invalid'"/>
        <xsl:catch errors="err:XTTE1510" select="'schema-error'"/>
      </xsl:try>
    </xsl:variable>
    <xsl:value-of select="(string($valid/invoice/@id), $invalid-status)" separator="&#10;"/>
  </xsl:template>
</xsl:stylesheet>
